From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spotify segfault
Date: Mon, 14 Feb 2022 19:42:28 +0000
Message-ID: <21394.c1039482099@nixpkgs.nixlore.dev>
In-Reply-To: <21394@nixpkgs.nixlore.dev>
References: <21394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21394#issuecomment-1039482099
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still an issue

https://stackoverflow.com/questions/137773/what-does-the-no-version-information-available-error-from-linux-dynamic-linker
suggests that curl version is too old

fixed by updating my system

ideally spotify/default.nix should pin the right curl version
