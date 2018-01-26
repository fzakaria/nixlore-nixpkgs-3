From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.initrd.network.ssh.hostRSAKey` breaks activation if removed
Date: Fri, 26 Jan 2018 13:43:08 +0000
Message-ID: <34262.c360787814@nixpkgs.nixlore.dev>
In-Reply-To: <34262@nixpkgs.nixlore.dev>
References: <34262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34262#issuecomment-360787814
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the looks of #8, we won't be getting a perfect solution anytime soon. That leaves the options of "fixing" systemd-boot (which would make it more fragile), or simply documenting the bug in the hostess key and related attributes. I'm inclined towards the latter.
