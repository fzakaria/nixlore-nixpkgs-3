From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv crashes with scripts using luasocket
Date: Fri, 29 May 2020 03:33:51 +0000
Message-ID: <88584.c635737882@nixpkgs.nixlore.dev>
In-Reply-To: <88584@nixpkgs.nixlore.dev>
References: <88584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88584#issuecomment-635737882
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can now confirm that the problem only exists when using the luarocks version of luasocket. Using the GitHub version of luasocket, as we did before commit 274715cbc355e9d50e07a2f60a65a183f7d9855d, fixed the issue. I'll prepare a PR reverting part of that commit so we can have mpv with both libsamba and luasocket working properly
