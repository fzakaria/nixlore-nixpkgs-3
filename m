From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Split lego state directories causes account rate limits
Date: Thu, 23 Apr 2020 12:36:54 +0000
Message-ID: <85152.c618377474@nixpkgs.nixlore.dev>
In-Reply-To: <85152@nixpkgs.nixlore.dev>
References: <85152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85152#issuecomment-618377474
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PLEASE backport this to 20.03, since it's a serious bug, with effectively completely breaks the lets-encrypt-certificate-renewal in 20.03 if more than 10 certificates are used on a server.
