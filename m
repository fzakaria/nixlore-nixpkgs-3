From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpra: avoid double-wrapping
Date: Sat, 22 Aug 2020 20:44:25 +0000
Message-ID: <88021.c678692051@nixpkgs.nixlore.dev>
In-Reply-To: <88021@nixpkgs.nixlore.dev>
References: <88021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88021#issuecomment-678692051
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok it's fixed. It wasn't #41106, it was a different regression introduced by this change. I didn't hit it because I use xpra in CLI. Maybe it's better to keep the doublewrapping on account of *don't fix it if it ain't broke*?
