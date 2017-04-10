From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add aggregate job for a forthcoming nixpkgs-darwin-unstable channel
Date: Mon, 10 Apr 2017 18:06:28 +0000
Message-ID: <24799.c293031119@nixpkgs.nixlore.dev>
In-Reply-To: <24799@nixpkgs.nixlore.dev>
References: <24799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24799#issuecomment-293031119
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-unstable` doesn't really test things that matter to Darwin users and this paves the way towards more formal darwin-nixpkgs releases (like we have on NixOS). Is there a better way to do that? Ideally we'd have some sort of cross-platform task force for `nixpkgs` releases, but I think most Linux nixpkgs users are already on NixOS...
