From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pillow: 6.2.1 -> 7.1.2
Date: Sun, 03 May 2020 18:18:13 +0000
Message-ID: <77714.c623156329@nixpkgs.nixlore.dev>
In-Reply-To: <77714@nixpkgs.nixlore.dev>
References: <77714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77714#issuecomment-623156329
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anybody have some insight on why some of the image tests are now failing?
(Assuming ofborg will post the results...)

Going to run `nix-review` with only the failing packages after a full run so it’s easier to parse the errors, and see if I can get a list of packages that are failing explicitly due to this bump.
