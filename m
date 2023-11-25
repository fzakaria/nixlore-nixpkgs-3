From: "iavael" <iavael@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Snap support
Date: Sat, 25 Nov 2023 15:25:38 +0000
Message-ID: <30336.c1826357370@nixpkgs.nixlore.dev>
In-Reply-To: <30336@nixpkgs.nixlore.dev>
References: <30336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30336#issuecomment-1826357370
X-GitHub-Login: iavael
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sepero snapd on Ubuntu uses ubuntu-specific features of apparmor, that most other distros usually don't. And it overall tied to apparmor, that most distros don't have.

If you use nixos, I think you are shouldn't be bothered about running snaps without apparmor, because you don't use it to run any software on your computer anyway.
