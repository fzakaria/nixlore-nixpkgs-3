From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: enable Kerberos in non-fetchurl builds
Date: Tue, 26 Sep 2017 15:20:56 +0000
Message-ID: <29785.c332233799@nixpkgs.nixlore.dev>
In-Reply-To: <29785@nixpkgs.nixlore.dev>
References: <29785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29785#issuecomment-332233799
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the kerberos package currently defaults to MIT Kerberos, which is much more widely used, so will make the Kerberos support in our curl much more usable.
