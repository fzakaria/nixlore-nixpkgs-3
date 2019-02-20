From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Wed, 20 Feb 2019 21:58:47 +0000
Message-ID: <53120.c465771640@nixpkgs.nixlore.dev>
In-Reply-To: <53120@nixpkgs.nixlore.dev>
References: <53120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53120#issuecomment-465771640
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

virtualbox also discontinued supporting `i686-linux` with version 6, and claim they'll still support version 5.2 (funnily inside not inside their release notes, just on the [website](https://www.virtualbox.org/wiki/Downloads))

> Please also use version 5.2 if you still need support for 32-bit hosts, as this has been discontinued in 6.0. Version 5.2 will remain supported until July 2020.

So we should drop i686-linux from `meta`.
