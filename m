From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bugwarrior : 1.0.2 -> 1.4.0
Date: Sat, 11 Jun 2016 07:45:36 +0000
Message-ID: <16127.c225342803@nixpkgs.nixlore.dev>
In-Reply-To: <16127@nixpkgs.nixlore.dev>
References: <16127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16127#issuecomment-225342803
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @zimbatm. That's already what is done, I was just wondering whether it was possible at the python build system level to only partially disable the tests.

Btw, I don't understand the travis error, as it is failing on a dependency of bugwarrior (taskw) which seemed to build fine on hydra and on my machine (and which isn't touched by the pr), for some strange permissions problems.
