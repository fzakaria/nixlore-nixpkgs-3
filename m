From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tomcat: add purifyOnStart option
Date: Mon, 29 Oct 2018 11:47:43 +0000
Message-ID: <44303.c433881400@nixpkgs.nixlore.dev>
In-Reply-To: <44303@nixpkgs.nixlore.dev>
References: <44303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44303#issuecomment-433881400
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst @Mic92 I added the `purifyOnStart` option to protect against removing things by default.

Now that it's in place, I'm thinking about going back to deleting everything (except the specifically preserved subdirectories) from `baseDir`, instead of deleting explicitly listed items. What do you think about it?
