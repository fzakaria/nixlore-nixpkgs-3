From: "brodul" <brodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mumble-1.2.4 and speech-dispatcher-0.7.1: speech-dispatcher can not find modules
Date: Sat, 25 Jan 2014 19:59:16 +0000
Message-ID: <1287.c33298539@nixpkgs.nixlore.dev>
In-Reply-To: <1287@nixpkgs.nixlore.dev>
References: <1287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1287#issuecomment-33298539
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I did some research.

So basically the speech-dispatcher is broken because there are no modules to call so no festival or espeak module.
Nixpkgs has currently the espeak in the repo.

There is an easy fix that disable the speech-dispatcher support from mumble. For me personally this is a minor feature.
