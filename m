From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: add support for specifying additional nix paths
Date: Tue, 06 Aug 2019 09:21:57 +0000
Message-ID: <63201.c518587370@nixpkgs.nixlore.dev>
In-Reply-To: <63201@nixpkgs.nixlore.dev>
References: <63201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63201#issuecomment-518587370
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @edolstra about `mkAfter`. If Nix path search algorithm works "whoever is first, wins" then this is enough to allow both "append" and "override single" intents. The release notes should be added though.
