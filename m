From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aws-sam-translator: 1.11.0 -> 1.12.0 fix python-unstable
Date: Wed, 17 Jul 2019 22:04:25 +0000
Message-ID: <65003.c512585928@nixpkgs.nixlore.dev>
In-Reply-To: <65003@nixpkgs.nixlore.dev>
References: <65003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65003#issuecomment-512585928
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That won't work becuase aws-sam-translator here depends on jsonschema >= 3. The old version is in master https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/jsonschema/default.nix
