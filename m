From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cleanSource now filters cmake cache
Date: Wed, 27 Sep 2017 02:50:07 +0000
Message-ID: <29828.c332393632@nixpkgs.nixlore.dev>
In-Reply-To: <29828@nixpkgs.nixlore.dev>
References: <29828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29828#issuecomment-332393632
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact I wonder if we should not have a (possibly other) cleaning function that depends on the type of program: obeys (ignores *.pyc for python projets, *.o for C projects),  .gitignore, ignore the "build" folder for CMake based programs etc
