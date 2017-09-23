From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slock: adds ability to add custom patches
Date: Sat, 23 Sep 2017 15:43:47 +0000
Message-ID: <29108.c331643726@nixpkgs.nixlore.dev>
In-Reply-To: <29108@nixpkgs.nixlore.dev>
References: <29108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29108#issuecomment-331643726
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@geistesk I think these patches provided by upstream are more like "extra features" than "extra patches". If we let user to fetch the patches themselves or let user to use their own patches, the patch may not be applicable anymore when `slock` receive a version update. If we provide options like `enableCapscolor` and `enableControlClear`, then who update the `slock` package can also update the version of these patches provided by upstream.

And if users really need to add custom patches, they can use method mentioned by @globin
