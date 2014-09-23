From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvpx fails on darwin
Date: Tue, 23 Sep 2014 12:18:19 +0000
Message-ID: <4227.c56510977@nixpkgs.nixlore.dev>
In-Reply-To: <4227@nixpkgs.nixlore.dev>
References: <4227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4227#issuecomment-56510977
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The log shows it fails because of compiler not supporting some new assembly opcodes. I don't really remember what compiler is used on darwin by default, but maybe it's the impure native one, which would cause such issues.
