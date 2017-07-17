From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchnixpkgs: init
Date: Mon, 17 Jul 2017 06:21:34 +0000
Message-ID: <26802.c315675659@nixpkgs.nixlore.dev>
In-Reply-To: <26802@nixpkgs.nixlore.dev>
References: <26802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26802#issuecomment-315675659
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about `fetchNixpkgsForIFD`. With Nix 1.12 this function can be written
with `fetchTarball`, however then it will require a different hash, which is
why I think it is important not to take the `fetchNixpkgs` name yet.
