From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: add bs-platform
Date: Fri, 30 Aug 2019 17:54:54 +0000
Message-ID: <66914.c526692154@nixpkgs.nixlore.dev>
In-Reply-To: <66914@nixpkgs.nixlore.dev>
References: <66914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66914#issuecomment-526692154
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just curious, does this work? IIRC bucklescript uses `postInstall` script to build their executables, which requires ninja and a specific ocaml version.
