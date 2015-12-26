From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Sat, 26 Dec 2015 16:34:17 +0000
Message-ID: <11798.c167342183@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-167342183
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole point is that it wouldn't be necessary to refer to it when building stdenv, right? Since cc-wrapper works fine in nix builds, it only fails for the user?
