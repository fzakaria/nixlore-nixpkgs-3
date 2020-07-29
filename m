From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovim: consolidate makeWrapper arguments and more
Date: Wed, 29 Jul 2020 11:24:17 +0000
Message-ID: <88110.c665607689@nixpkgs.nixlore.dev>
In-Reply-To: <88110@nixpkgs.nixlore.dev>
References: <88110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88110#issuecomment-665607689
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil thanks for the review! I've patched the changes that fix the escaping, along with some changes that should prevent double wrapping. I've also added that override to my overlays so I should be able to quickly test it. I tested it briefly by running the executables and I inspected the directory and the files and it seems good to me. Please let me know if you find anything wrong.
