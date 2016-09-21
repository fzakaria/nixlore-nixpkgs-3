From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: md5 -> sha256
Date: Wed, 21 Sep 2016 08:21:33 +0000
Message-ID: <18802.c248543931@nixpkgs.nixlore.dev>
In-Reply-To: <18802@nixpkgs.nixlore.dev>
References: <18802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18802#issuecomment-248543931
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> -    third_party = [ (let md5 = "185d60944ea767075d27247c3162b3bc"; in fetchurl rec {
> 
> Why is this md5 still needed?

md5 is a part of the URL there.
