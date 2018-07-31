From: "AveryLychee" <AveryLychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: treesheets segfaults when built from source, but not when installed from cache
Date: Tue, 31 Jul 2018 13:31:29 +0000
Message-ID: <44259.c409221663@nixpkgs.nixlore.dev>
In-Reply-To: <44259@nixpkgs.nixlore.dev>
References: <44259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44259#issuecomment-409221663
X-GitHub-Login: AveryLychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

treesheets built from source still segfaults with sandboxing on (regardless of whether I use the version in this repository or the latest version)

(The details I'm using for the latest version are:
```
    rev    = "52aa49ef12430ecb33535bcaabcdd2119801e734";
    sha256 = "02q3fyh6a3c8cfkp2j13qpca486nj0f080xrx4hdzczrzmhqhhmm";
```
and changing the version to `2018-07-20`, in case you would like to test that)
