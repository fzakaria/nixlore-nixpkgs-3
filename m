From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: make machine configuration configurable
Date: Tue, 09 Apr 2019 19:48:00 +0000
Message-ID: <59225.rc273671349@nixpkgs.nixlore.dev>
In-Reply-To: <59225.patch.d180cb98503d@nixpkgs.nixlore.dev>
References: <59225@nixpkgs.nixlore.dev> <59225.patch.d180cb98503d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59225#discussion_r273671349
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -86,7 +86,7 @@ rec {
>      i486     = { bits = 32; significantByte = littleEndian; family = "x86"; };
>      i586     = { bits = 32; significantByte = littleEndian; family = "x86"; };

where the name is the same it is not needed.
