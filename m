From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.initrd.network.ssh.hostRSAKey` breaks activation if removed
Date: Sat, 12 Feb 2022 18:08:42 +0000
Message-ID: <34262.c1037360310@nixpkgs.nixlore.dev>
In-Reply-To: <34262@nixpkgs.nixlore.dev>
References: <34262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34262#issuecomment-1037360310
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've resolved this to my satisfaction for my own systems, using Agenix to handle the SSH keys. It's not a true fix, but if you come across this bug in 2022 you might try that.
