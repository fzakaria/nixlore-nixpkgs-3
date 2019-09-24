From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breeze-plymouth: allow usage of custom logo
Date: Tue, 24 Sep 2019 17:44:05 +0000
Message-ID: <69357.r292594867@nixpkgs.nixlore.dev>
In-Reply-To: <69357@nixpkgs.nixlore.dev>
References: <69357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69357#pullrequestreview-292594867
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Very sensible, I like it. Not sure why I didn't do this to begin with...

Given that the logo file gets copied into `etc` in the main module, do we actually need to put it into the theme? I think we do, which is the reason I did it, but worth checking whether we need both.

Reviewed-by: michaelpj <michaelpj@users.noreply.github.com>
