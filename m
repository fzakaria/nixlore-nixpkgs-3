From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: Add update script
Date: Fri, 23 Feb 2018 05:14:13 +0000
Message-ID: <35116.c367912074@nixpkgs.nixlore.dev>
In-Reply-To: <35116@nixpkgs.nixlore.dev>
References: <35116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35116#issuecomment-367912074
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess most packages would be able to use a more generic update mechanism as described https://github.com/NixOS/nixpkgs/issues/33848.
Actually come to think of it `updateScript` should probably be an attribute of the src.
