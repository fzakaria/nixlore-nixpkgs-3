From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gradle fails to run on 16.03
Date: Tue, 08 Aug 2017 15:28:02 +0000
Message-ID: <14596.c320991709@nixpkgs.nixlore.dev>
In-Reply-To: <14596@nixpkgs.nixlore.dev>
References: <14596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14596#issuecomment-320991709
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it might be due in part to https://github.com/NixOS/nixpkgs/commit/6c9c59067b1927f37f02a23d2cbe776d8cb6c1fc having amended the patchelf invocation to use `.lib`, but not the manual dependency tracker below it.
