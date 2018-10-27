From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gobject-introspection-1.52.1: cairo-1.0.typelib contains non-absolute path
Date: Sat, 27 Oct 2018 14:51:05 +0000
Message-ID: <34080.c433627139@nixpkgs.nixlore.dev>
In-Reply-To: <34080@nixpkgs.nixlore.dev>
References: <34080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34080#issuecomment-433627139
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we drop the `cairo-1.0.gir.in` file totally from the `gobjectIntrospection` package and then patch the `cairo` package to extract that file from `gobjectIntrospection.src`?
