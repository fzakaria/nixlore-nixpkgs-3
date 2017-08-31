From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin-stdenv: Don't use `nativeTools`
Date: Thu, 31 Aug 2017 20:27:13 +0000
Message-ID: <28798.c326411282@nixpkgs.nixlore.dev>
In-Reply-To: <28798@nixpkgs.nixlore.dev>
References: <28798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28798#issuecomment-326411282
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stdenv.__bootPackages.gettext` has a bootstrap tools dep now. How odd...
