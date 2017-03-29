From: "vegai" <vegai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh VerifyHostKeyDNS=yes can not verify sshfp-rr via dnssec
Date: Wed, 29 Mar 2017 05:40:06 +0000
Message-ID: <12470.c289988173@nixpkgs.nixlore.dev>
In-Reply-To: <12470@nixpkgs.nixlore.dev>
References: <12470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12470#issuecomment-289988173
X-GitHub-Login: vegai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps this is what peti meant: https://github.com/NixOS/nixpkgs/issues/24433 breaks for me :)

Perhaps this can still be the new default, but it should be probably documented properly since the risk of breaking against consumer routers.
