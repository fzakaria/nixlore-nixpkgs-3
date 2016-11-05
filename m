From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: There needs to be an automated tool to harvest the NVD vulnerability database and match it with the current nixpkgs tree.
Date: Sat, 05 Nov 2016 02:15:33 +0000
Message-ID: <20176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20176
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, people like @grahamc are manually doing this in their vulnerability roundup sprints. This means it's error prone, and isn't reliable (no offence!).  By having an automated tool, we could automatically open issues, have a counter on the readme showing how many CVEs currently apply, and keep it up to date.

This is, in my opinion, a necessary prerequisite for reliable security updates (#10851).

From [NIST Special Publication 800-150: Guide to Cyber Threat Information Sharing (pdf)](http://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-150.pdf):

> **Use secure, automated workflows to publish, consume, analyze, and act upon cyber threat information.**
>The use of standardized data formats and transport protocols to share cyber threat information makes it easier to automate threat information processing. The use of automation enables cyber threat information to be rapidly shared, transformed, enriched, analyzed, and acted upon with less need for manual intervention.

Current related tools that I know of: 
- http://monitor.nixos.org/ (could be improved to create github tickets for each vuln match)
- https://github.com/flyingcircusio/vulnix (could be run on hydra, maybe?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20176
