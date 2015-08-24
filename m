From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix updmap invocation in texLive
Date: Mon, 24 Aug 2015 20:38:45 +0000
Message-ID: <9430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9430
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #9318 

this fixes a build-time failure in xcolor and a runtime failure in texlive-core. I guess there's work underway to overhaul all the tex infrastructure; however this may be a useful patch in the meantime

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9430
base-commit: 33f287380bdbd679306adcca33645190d160e625
