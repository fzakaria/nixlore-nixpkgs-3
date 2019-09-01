From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make nixos.stateVersion mandatory
Date: Sun, 01 Sep 2019 12:58:42 +0000
Message-ID: <65314.c526916941@nixpkgs.nixlore.dev>
In-Reply-To: <65314@nixpkgs.nixlore.dev>
References: <65314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65314#issuecomment-526916941
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make the switch less painful, I think we should handle this like a deprecation (basically deprecating omittance of `stateVersion`).
So IMO, another PR (for 19.09) which emits a warning would be more appropriate. This PR could go into 20.03, then.
