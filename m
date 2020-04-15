From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/acme: Fix ordering of certificate requests (#81482)
Date: Wed, 15 Apr 2020 18:53:40 +0000
Message-ID: <85223.c614218208@nixpkgs.nixlore.dev>
In-Reply-To: <85223@nixpkgs.nixlore.dev>
References: <85223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85223#issuecomment-614218208
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @m1cr0man that also doesn't seem to be true. It seems to be there. Though ACME support for apache httpd wasn't there yet in 19.09 so perhaps you're referring to the old situation before this was merged?

Ah, looking at this now I believe it's not showing up on my system because I'm not using `enableACME` with my vhosts (doing it manually because I have a wildcard certificate). Never mind me so! :sweat_smile:
