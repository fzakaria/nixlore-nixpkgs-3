From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble building libreoffice-fresh (5.2.1.2)
Date: Thu, 10 Jan 2019 20:12:35 +0000
Message-ID: <19071.c453237048@nixpkgs.nixlore.dev>
In-Reply-To: <19071@nixpkgs.nixlore.dev>
References: <19071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19071#issuecomment-453237048
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I guess we should convince the LibreOffice team to change this test, but since my packages are now built on non-ZFS servers I didn't bother...

Well, we switch off quite a few tests with unclear behaviour; I would 
merge disabling just that test if someone checks that this is indeed the
only problem on ZFS (or finds out the exact list of tests to switch
off).
