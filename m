From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Wed, 01 Jan 2020 18:28:15 +0000
Message-ID: <76420.c570073325@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-570073325
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a pushed a potential fix, can you try it ?

It seems to work with the command line now, thanks!

On an interesting side note, the `aapt2` binary in the v27 api sdk directory (the one from the error message in my previous comment) did still not work. I then updated the sdk version to v28 everywhere, and this worked.

Now I just need to figure out a way to get this working within android studio...
