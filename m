From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krb5Full has lots of "non-dev" binaries in the dev output
Date: Tue, 24 Apr 2018 19:23:48 +0000
Message-ID: <39424.c384050234@nixpkgs.nixlore.dev>
In-Reply-To: <39424@nixpkgs.nixlore.dev>
References: <39424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39424#issuecomment-384050234
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That one seems a bit different isn't it? It seems like in the past `kinit` and `kdestroy` were in the default output and now aren't anymore. I only noticed this because a friend of mine had `krb5Full` in his `systemPackages` in 17.09 and was asking me "where the hell did `kinit` go" when he upgraded to 18.03 😄
