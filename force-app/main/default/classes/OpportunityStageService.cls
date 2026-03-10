public class OpportunityStageService {
    /**
     * Sets StageName based on Amount for the given Opportunities.
     * Bulk-safe: works for 1..N records.
     */
    public static void applyStageByAmount(List<Opportunity> opps) {
        if (opps == null || opps.isEmpty()) return;

        for (Opportunity o : opps) {
            if (o == null) continue;

            // Skip if Amount is null
            if (o.Amount == null) continue;

            if (o.Amount >= 50000) {
                o.StageName = 'Proposal/Price Quote';
            } else {
                o.StageName = 'Qualification';
            }
        }
    }
}