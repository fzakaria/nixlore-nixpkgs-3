From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Improve and standardize input methods
Date: Sat, 20 Feb 2016 23:07:10 +0000
Message-ID: <11254.c186698344@nixpkgs.nixlore.dev>
In-Reply-To: <11254@nixpkgs.nixlore.dev>
References: <11254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11254#issuecomment-186698344
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc Thanks for pointing. Yes, I raised some concerns in the issues description related `*-with-plugins` package. Actually the code is coming from `fcitx-with-plugins` that is in turn based on [`pidgin-with-plugins`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/pidgin/wrapper.nix). 
I created a dedicated issue ( #13156 ) about on this, as it has a wider scope than this PR.
