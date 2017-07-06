From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What wrong with snat (nftables)?
Date: Thu, 06 Jul 2017 19:48:42 +0000
Message-ID: <27093.c313500309@nixpkgs.nixlore.dev>
In-Reply-To: <27093@nixpkgs.nixlore.dev>
References: <27093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27093#issuecomment-313500309
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 , doesn't work with any kernel version... Packets must leave from enp0s3 to wg0, but it doesn't.....
