From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Various build fixes
Date: Mon, 03 Sep 2018 17:10:41 +0000
Message-ID: <45967.c418163607@nixpkgs.nixlore.dev>
In-Reply-To: <45967@nixpkgs.nixlore.dev>
References: <45967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45967#issuecomment-418163607
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the original comment there two spaces between the username and the buildcommand, which is apparently a bug in ofborg. However I deleted the extra space and it seems to be working:

https://logs.nix.ci/?attempt_id=3560f106-d074-4a29-85fa-8fcca91f6a4c&key=nixos%2Fnixpkgs.45967
