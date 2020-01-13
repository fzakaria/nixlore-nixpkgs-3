From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: 1.0.0 -> 1.0.1
Date: Mon, 13 Jan 2020 15:12:31 +0000
Message-ID: <77437.c573710786@nixpkgs.nixlore.dev>
In-Reply-To: <77437@nixpkgs.nixlore.dev>
References: <77437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77437#issuecomment-573710786
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@retrry One is manually packaged in the `pythonPackages` set, one is automatically packaged with `poetry2nix` as a separate derivation not tied to what's in `pythonPackages`.

I'm not sure what to do with the one in `pythonPackages`, I don't consider that one a very useful derivation.
