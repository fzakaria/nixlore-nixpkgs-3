From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove winstone package and module?
Date: Sun, 24 Feb 2019 12:48:57 +0000
Message-ID: <56294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56294
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The winstone package and module were used to to serve up solr before 19.03. As of 19.03 this is no longer true, and winstone isn't used anywhere else in nixpkgs that I can see. This software hasn't seen an upstream release/update in over 10 years now, so I'm thinking it is time to remove this from nixpkgs. Maybe mark as going to be removed for 19.03 and then remove for 19.09?

Any thoughts from @rickynils or @pSub on this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56294
