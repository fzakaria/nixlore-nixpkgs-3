From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make it possible to override VSCode version
Date: Sat, 11 Aug 2018 12:59:15 +0000
Message-ID: <44897.c412273536@nixpkgs.nixlore.dev>
In-Reply-To: <44897@nixpkgs.nixlore.dev>
References: <44897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44897#issuecomment-412273536
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is possible, but the user will then need to hard-code the url from `fetchUrl` and otherwise to peek inside the derivation to understand what needs to be done.
