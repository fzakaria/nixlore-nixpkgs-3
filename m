From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 16
Date: Wed, 04 Jan 2017 20:10:27 +0000
Message-ID: <21642.c270473485@nixpkgs.nixlore.dev>
In-Reply-To: <21642@nixpkgs.nixlore.dev>
References: <21642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21642#issuecomment-270473485
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python-crypto` or `pycrypto` isn't being maintained anymore. According to [this comment](https://github.com/dlitz/pycrypto/issues/176#issuecomment-261803364) the issue has been resolved on master already 3 years ago, but it hasn't been included in any release. 

A maintained fork of `pycrypto` is [`pycryptodome`](https://github.com/Legrandin/pycryptodome). We should see if we can replace `pycrypto` with `pycryptodome`.
