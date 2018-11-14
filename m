From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-version: use version_ instead of version
Date: Wed, 14 Nov 2018 20:26:17 +0000
Message-ID: <50364.c438806154@nixpkgs.nixlore.dev>
In-Reply-To: <50364@nixpkgs.nixlore.dev>
References: <50364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50364#issuecomment-438806154
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but as it were before, it cascaded through to mkDerivation, which threw an error. See also: https://github.com/NixOS/nixpkgs/pull/47883#issuecomment-437974731
