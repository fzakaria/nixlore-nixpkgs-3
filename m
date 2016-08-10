From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use builtins.unsafeGetAttrPos or similar to provide better module system locations
Date: Wed, 10 Aug 2016 17:57:34 +0000
Message-ID: <15417.c238949510@nixpkgs.nixlore.dev>
In-Reply-To: <15417@nixpkgs.nixlore.dev>
References: <15417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15417#issuecomment-238949510
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, perhaps have the displayed location be `unsafeGetAttrPos` unless `key` is defined?
