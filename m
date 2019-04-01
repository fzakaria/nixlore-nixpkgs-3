From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libheif: 1.3.2 -> 1.4.0
Date: Mon, 01 Apr 2019 21:04:27 +0000
Message-ID: <58700.c478747355@nixpkgs.nixlore.dev>
In-Reply-To: <58700@nixpkgs.nixlore.dev>
References: <58700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58700#issuecomment-478747355
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update was already [merged into staging](https://github.com/NixOS/nixpkgs/pull/57280) since it causes lots of rebuilds.

BTW: The sha256 was incorrect (you can use `nix-prefetch-url -A libheif.src` the next time to get the correct one).
