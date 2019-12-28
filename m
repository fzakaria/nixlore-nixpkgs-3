From: "tesq0" <tesq0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unityhub: init at 2.2.2
Date: Sat, 28 Dec 2019 17:16:40 +0000
Message-ID: <65391.c569434473@nixpkgs.nixlore.dev>
In-Reply-To: <65391@nixpkgs.nixlore.dev>
References: <65391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65391#issuecomment-569434473
X-GitHub-Login: tesq0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to put unityhub in a separate package in case someone still wants to use the other one.
It works great. @PlumpMath Compiling a WebGL project seems to work as well, but i had to copy the  template files to the build folder manually. Other than that, it seems like it's ready to merge @veprbl.
