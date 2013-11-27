From: "brodul" <brodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mumble-1.2.4 and speech-dispatcher-0.7.1: speech-dispatcher can not find modules
Date: Wed, 27 Nov 2013 15:00:30 +0000
Message-ID: <1287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1287
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I start mumble the dummy module starts speaking that speech-dispatcher can't find any other modules that the dummy module. Which makes mumble unusable.

I think that the problem is that the speech-dispatcher module bins are missing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1287
