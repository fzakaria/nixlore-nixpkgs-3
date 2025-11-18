From: "coastalwhite" <coastalwhite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disabling x11-ssh-askpass while still using Xserver
Date: Tue, 18 Nov 2025 20:26:19 +0000
Message-ID: <25290.c3549461375@nixpkgs.nixlore.dev>
In-Reply-To: <25290@nixpkgs.nixlore.dev>
References: <25290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25290#issuecomment-3549461375
X-GitHub-Login: coastalwhite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think for anyone stumbling upon this issue and for maintainers. There is `programs.ssh.enableAskPassword = false` now. I think this can be closed.
