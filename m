From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grilo-plugins fails to build
Date: Wed, 17 Apr 2019 20:13:11 +0000
Message-ID: <59792.c484243323@nixpkgs.nixlore.dev>
In-Reply-To: <59792@nixpkgs.nixlore.dev>
References: <59792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59792#issuecomment-484243323
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably ought to propagate `libsoup` from `libgdata`, I only added it to `buildInputs` in https://github.com/NixOS/nixpkgs/pull/59793 since it is also a direct dependency of another plug-in.

Also this behaviour by meson is questionable.

cc @worldofpeace
