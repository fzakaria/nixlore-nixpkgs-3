From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell package gi-gdkx11 fails to build
Date: Wed, 22 Apr 2020 07:19:11 +0000
Message-ID: <77588.c617598628@nixpkgs.nixlore.dev>
In-Reply-To: <77588@nixpkgs.nixlore.dev>
References: <77588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77588#issuecomment-617598628
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout I guess every application including Taffybar that relies on gi-gdkx11 is broken in 20.03 

Apart from backporting  #79525 in the 20.03 is there a more appropriate fix ?

I understand why the haskell infrastructure in place would only works with unstable/master but then what is the point to propose a stable release based on it ?
