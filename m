From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: introduce and use `dontRecurseIntoAttrs`
Date: Thu, 21 Feb 2019 00:28:24 +0000
Message-ID: <56105.r206071291@nixpkgs.nixlore.dev>
In-Reply-To: <56105@nixpkgs.nixlore.dev>
References: <56105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56105#pullrequestreview-206071291
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I like the idea behind it, so :+1: 

(as a side note: unless I'm missing something, you also want to apply `dontRecurseIntoAttrs` on `weechatScripts` and `roundcubePlugins`. I'm "responsible" for both sub-packages and intentionally skipped the `recurseIntoAttrs` there).

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
