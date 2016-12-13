From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh VerifyHostKeyDNS=yes can not verify sshfp-rr via dnssec
Date: Tue, 13 Dec 2016 16:25:24 +0000
Message-ID: <12470.c266785641@nixpkgs.nixlore.dev>
In-Reply-To: <12470@nixpkgs.nixlore.dev>
References: <12470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12470#issuecomment-266785641
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, have you found a reason not to enable `edns0` by default? The RFC defining it is very old now and all reasonable DNS resolvers will support it now.
