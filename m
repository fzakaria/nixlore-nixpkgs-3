From: "aloiscochard" <aloiscochard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: Fix build (openssl wrapping)
Date: Fri, 20 May 2016 06:46:52 +0000
Message-ID: <15519.c220530260@nixpkgs.nixlore.dev>
In-Reply-To: <15519@nixpkgs.nixlore.dev>
References: <15519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15519#issuecomment-220530260
X-GitHub-Login: aloiscochard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now use `makeLibraryPath` as suggested by @joachifm and it works fine (NixOS).
