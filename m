From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: provide default console_cmd for slim
Date: Sat, 04 Jul 2015 23:10:29 +0000
Message-ID: <8642.c118561702@nixpkgs.nixlore.dev>
In-Reply-To: <8642@nixpkgs.nixlore.dev>
References: <8642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8642#issuecomment-118561702
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, question: should we pass `-p` to `login`, so env vars like `DISPLAY` remain available? I don't know if that would cause any security problems or not, or cause any other conflicts.
