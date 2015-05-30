From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild causes (Curl error 60) in download-from-binary-cache.pl
Date: Sat, 30 May 2015 10:56:02 +0000
Message-ID: <8070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8070
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm assuming that the issue lies with d6cbb061e3bb5d2a93196a4543cfbd7c2359bd84. The certificate for the hydra I'm using is valid, so this is certainly not a problem.

Might it be that omitting `/etc` from the path is the culprit?

cc @wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8070
