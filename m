From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Automate updating JetBrains products
Date: Wed, 05 Apr 2017 02:34:35 +0000
Message-ID: <24643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24643
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently get a trickle of PRs on each JetBrains product whenever somebody feels like updating the thing they use. They release fairly often, so it would be nice to write some automation for this process.

JetBrains [pointed me to](https://twitter.com/jetbrains/status/849192589626548224) an XML URL which seems to tell what the latest build number of each product is:

https://www.jetbrains.com/updates/updates.xml

On the downloads pages they also provide sha256 checksums, which will come in handy.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24643
