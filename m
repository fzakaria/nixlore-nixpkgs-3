From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hscolor fails to build
Date: Tue, 29 Dec 2015 12:36:15 +0000
Message-ID: <12018.c167780697@nixpkgs.nixlore.dev>
In-Reply-To: <12018@nixpkgs.nixlore.dev>
References: <12018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12018#issuecomment-167780697
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like your `/nix/store` is corrupt. I don't believe the recent updates could possibly cause I/O errors while trying to parse GHC core libraries.
