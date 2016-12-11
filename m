From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nghttp2: 1.16.1 -> 1.17.0
Date: Sun, 11 Dec 2016 18:11:29 +0000
Message-ID: <21029.c266297318@nixpkgs.nixlore.dev>
In-Reply-To: <21029@nixpkgs.nixlore.dev>
References: <21029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21029#issuecomment-266297318
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah ok lesson learned about CallPackage.
Yes boolean option flags seems like the way to go. I've seen that done in the [lighttpd](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/http/lighttpd/default.nix) definition also.
