From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: More purity in native stdenvs?
Date: Tue, 27 Aug 2013 15:34:28 +0000
Message-ID: <874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/874
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any reason why we use native tools (like sed) in native stdenvs? I understand that some things need to be native (e.g. libc), but otherwise it seems to me to strive for as much purity as possible.

I thought this was the case already, found out after discussion about perl on darwin http://article.gmane.org/gmane.linux.distributions.nixos/11363

I would propose a PR myself, but I've never used any "native" platform, so I'm certainly not a good person for this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/874
