From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go 1.6 on Darwin doesn't build
Date: Tue, 20 Sep 2016 21:12:13 +0000
Message-ID: <18223.c248435885@nixpkgs.nixlore.dev>
In-Reply-To: <18223@nixpkgs.nixlore.dev>
References: <18223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18223#issuecomment-248435885
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sly010 I think this is some sort of signing/security issue, probably because of the way the darwin stdenv currently works. There are no issues with x509 when running as root IIRC.
