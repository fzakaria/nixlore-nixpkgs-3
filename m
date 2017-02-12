From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] worker: init at 3.8.5
Date: Sun, 12 Feb 2017 19:06:15 +0000
Message-ID: <22707.c279240212@nixpkgs.nixlore.dev>
In-Reply-To: <22707@nixpkgs.nixlore.dev>
References: <22707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22707#issuecomment-279240212
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You didn't include the package in all-packages.nix, so it won't be referenced anywhere. I assume this isn't intentional
