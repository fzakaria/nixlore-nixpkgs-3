From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leocad: 17.02 -> 17.07
Date: Sat, 30 Dec 2017 01:28:45 +0000
Message-ID: <33193.c354520090@nixpkgs.nixlore.dev>
In-Reply-To: <33193@nixpkgs.nixlore.dev>
References: <33193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33193#issuecomment-354520090
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, you are right, that's probably what fails. But then when I tried to change it to `c++`, build failed anyway, after transpiling some `.moc` files. Generated `Makefile` had multiple `g++` mentions.

Perhaps! But having something to build on Darwin is not critical.
