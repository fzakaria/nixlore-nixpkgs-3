From: "jsravn" <jsravn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot open qt cretor help
Date: Thu, 01 Dec 2022 18:37:01 +0000
Message-ID: <59580.c1334186997@nixpkgs.nixlore.dev>
In-Reply-To: <59580@nixpkgs.nixlore.dev>
References: <59580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59580#issuecomment-1334186997
X-GitHub-Login: jsravn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The withDocumentation flag is just plain broken. See: https://github.com/NixOS/nixpkgs/blob/8ff7b290e6dd47d7ed24c6d156ba60fc3c83f100/pkgs/development/tools/qtcreator/default.nix#L76

Not sure why it's disabled by default in the first place - usually you always want the docs with an IDE.
