From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] Respect umask settings in Transmission config
Date: Fri, 25 Sep 2015 03:47:44 +0000
Message-ID: <10050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10050
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In NixOS/nixpkgs@da6bc44dd7eb39b68d9b16bc398e64248d7a09c3 @thoughtpolice
made the Transmission NixOS module override the umask setting in the
Transmission config. This commit removes that override.

I want a different umask setting and I guess it is possible that other
people might want it to. Thus I think it is a good idea to respect the
umask settings in the Transmission config.

@thoughtpolice could you perhaps elaborate on your reasons for overriding the umask setting? Perhaps my reasoning for wanting a different umask is flawed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10050
base-commit: 0c1ed282f03cbcff8b695acb61872e1bb8a1a6da
