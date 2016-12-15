From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh VerifyHostKeyDNS=yes can not verify sshfp-rr via dnssec
Date: Thu, 15 Dec 2016 17:00:17 +0000
Message-ID: <12470.c267381495@nixpkgs.nixlore.dev>
In-Reply-To: <12470@nixpkgs.nixlore.dev>
References: <12470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12470#issuecomment-267381495
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not aware of any reason why `edns0` should not be enabled by default. I know that other distributions *don't* enable it, but it's probably an arbitrary choice. Personally, I don't find DNSSEC very useful, so I lean towards *not* enabling it. I don't feel strongly about this issue though.
