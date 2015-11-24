From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroku: Update to 4.27.6. Fixes #10298
Date: Tue, 24 Nov 2015 23:14:54 +0000
Message-ID: <11249.c159436008@nixpkgs.nixlore.dev>
In-Reply-To: <11249@nixpkgs.nixlore.dev>
References: <11249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11249#issuecomment-159436008
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing heroku package is completely unusable for me at the moment (it randomly broke two or so days ago), so definitely :+1: on this. Works for me on my laptop.

Technically `heroku-cli` is a different package than the original `heroku` since this is a rewrite of the original toolchain and I do notice that some commands are missing, notably `heroku logs`. Might also be surprising for people since they will now have to use `heroku-cli` directly instead of using `heroku` to run commands.

Never-the-less, as far as I'm concerned, I'm using this now.
