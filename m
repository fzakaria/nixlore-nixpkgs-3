From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildEnv (breaking texlive): allow very big lists to be passed
Date: Wed, 09 Sep 2015 18:51:06 +0000
Message-ID: <9757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9757
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/287#issuecomment-138883657. I imagine this as a size check in `buildEnv`; when input list is too large, it's passed via file.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9757
