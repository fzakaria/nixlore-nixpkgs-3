From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin-stdenv: Don't use `nativeTools`
Date: Thu, 31 Aug 2017 22:09:37 +0000
Message-ID: <28798.c326433810@nixpkgs.nixlore.dev>
In-Reply-To: <28798@nixpkgs.nixlore.dev>
References: <28798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28798#issuecomment-326433810
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the allowed requisites issue in a gross way. The right solution is to make sure that `${stdenv.cc.cc}/lib` doesn't contain every last damn thing in the bootstrap tools.
