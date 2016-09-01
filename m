From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: "unable to decommit memory: Invalid argument"
Date: Thu, 01 Sep 2016 00:20:13 +0000
Message-ID: <18118.c243941062@nixpkgs.nixlore.dev>
In-Reply-To: <18118@nixpkgs.nixlore.dev>
References: <18118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18118#issuecomment-243941062
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PierreR, the glibc, or binutils, or hardening flags could all be causing this but using kernel 4.7 does fix it.
