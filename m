From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unstable channel hasn't updated in a week
Date: Thu, 25 Feb 2016 07:14:26 +0000
Message-ID: <13439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13439
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... and it's still vulnerable.

There's a problem that I can't reproduce but Hydra reproduces it repeatedly http://hydra.nixos.org/build/32267159. It's seems as if `passAsFile` doesn't work well on Hydra.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13439
