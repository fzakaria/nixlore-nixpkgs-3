From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Julia language: update to a fresh version
Date: Wed, 01 Aug 2012 11:14:11 +0000
Message-ID: <80.c7424610@nixpkgs.nixlore.dev>
In-Reply-To: <80@nixpkgs.nixlore.dev>
References: <80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80#issuecomment-7424610
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

32-on-64 builds OK and even runs somehow. About tests - I am currently improving the build (turns out it does wrong checks and some libraries cannot be found in runtime; these are some of LA libraries, so they are not essential for what I consider basic operation of julia and I missed these problems on cursory evaluation)
