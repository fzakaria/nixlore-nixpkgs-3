From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Popcorn time changed their package format / download source
Date: Tue, 14 Jul 2015 20:05:40 +0000
Message-ID: <8800.c121366312@nixpkgs.nixlore.dev>
In-Reply-To: <8800@nixpkgs.nixlore.dev>
References: <8800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8800#issuecomment-121366312
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it was indeed missing libudev. I found a workaround that was used in Spotify's package and used a similar approach: https://github.com/bobvanderlinden/nixpkgs/commit/2df53225b0b2aa7aafe28d2682d502b7c4644c45

It now seems to be working, video as well as the tv shows tab!
