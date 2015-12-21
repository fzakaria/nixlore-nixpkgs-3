From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: 3.3.3 -> 3.3.9
Date: Mon, 21 Dec 2015 16:08:23 +0000
Message-ID: <11867.c166343938@nixpkgs.nixlore.dev>
In-Reply-To: <11867@nixpkgs.nixlore.dev>
References: <11867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11867#issuecomment-166343938
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like #7722 encountered the same thing. It has to do with the build user not setting $HOME.
