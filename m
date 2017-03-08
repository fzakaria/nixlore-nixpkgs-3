From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build error with hardware.bumblebee.driver = "nouveau";
Date: Wed, 08 Mar 2017 10:19:18 +0000
Message-ID: <23628.c285002786@nixpkgs.nixlore.dev>
In-Reply-To: <23628@nixpkgs.nixlore.dev>
References: <23628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23628#issuecomment-285002786
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the underlying cause seems to be that `primus.glvnd` may be null and isn't filtered for library paths of primusrun
