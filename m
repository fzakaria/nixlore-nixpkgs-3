From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroku: 3.43.16 -> 7.5.7
Date: Fri, 20 Jul 2018 11:19:31 +0000
Message-ID: <42869.c406571747@nixpkgs.nixlore.dev>
In-Reply-To: <42869@nixpkgs.nixlore.dev>
References: <42869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42869#issuecomment-406571747
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes I have a branch here: https://github.com/zimbatm/nixpkgs/tree/heroku-7.5.10

It fails with `npm ERR! network request to http://www.example.com/@heroku-cli%2fcolor failed, reason: getaddrinfo ENOTFOUND www.example.com www.example.com:80` because I suspect it doesn't get placed in the right location. I suspect that npm2nix doesn't understand the `@team/package` format and places the package in the wrong location.
