From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovim: consolidate makeWrapper arguments and more
Date: Tue, 04 Aug 2020 06:16:23 +0000
Message-ID: <88110.c668402028@nixpkgs.nixlore.dev>
In-Reply-To: <88110@nixpkgs.nixlore.dev>
References: <88110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88110#issuecomment-668402028
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I forgot that Darwin don't have desktop entries. Should be fixed with https://github.com/NixOS/nixpkgs/pull/94643 .
