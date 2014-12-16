From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't download cache info from cache.nixos.org
Date: Tue, 16 Dec 2014 11:41:42 +0000
Message-ID: <5349.c67147310@nixpkgs.nixlore.dev>
In-Reply-To: <5349@nixpkgs.nixlore.dev>
References: <5349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5349#issuecomment-67147310
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, I see. Well it looks like `nix-build` is now using the cache without me having to specify `CURL_CA_BUNDLE`, so this bug at least was fixed by updating. Thanks :)
