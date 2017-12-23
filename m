From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitHub unstable archive tracking issue
Date: Sat, 23 Dec 2017 03:16:50 +0000
Message-ID: <32997.c353703872@nixpkgs.nixlore.dev>
In-Reply-To: <32997@nixpkgs.nixlore.dev>
References: <32997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32997#issuecomment-353703872
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `#L` should have been a part of the link.

Fixed!

There are a lot of places in Nixpkgs tree where `fetchzip` is used with a GitHub archive (about 200), and if this were to be done in two steps (incorrect `fetchurl` -> `fetchzip`, `fetchzip` -> `fetchFromGitHub`) these cases would also be handled.
