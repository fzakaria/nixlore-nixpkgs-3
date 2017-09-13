From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib, treewide: Add `*Platform.extensions` and use it where possible
Date: Wed, 13 Sep 2017 14:57:35 +0000
Message-ID: <29282.c329194930@nixpkgs.nixlore.dev>
In-Reply-To: <29282@nixpkgs.nixlore.dev>
References: <29282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29282#issuecomment-329194930
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Yes it is. `stdenv.{build,host,target}Platform.extensions.sharedLibrary` are all defined and meaningful.
