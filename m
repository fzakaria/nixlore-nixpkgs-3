From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs-unstable channel on nixos.org lags significantly behind git
Date: Thu, 05 Jul 2018 17:23:44 +0000
Message-ID: <43077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43077
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://nixos.org/channels/nixpkgs-unstable redirects to
https://d3g5gsiof5omrk.cloudfront.net/nixpkgs/nixpkgs-18.09pre143801.5ac6ab091a4 ,
which is at 5ac6ab091a4 (Jun 24)

while git channel https://github.com/NixOS/nixpkgs-channels/tree/nixpkgs-unstable is at 14a9ca27e69e33ac8ffb7 (Jul 1)

I'd expect them to be in sync (except maybe for a short delay updating the mirrors).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43077
