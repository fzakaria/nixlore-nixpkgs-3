From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-up: init at 1.4.0
Date: Sat, 28 May 2016 13:04:58 +0000
Message-ID: <15751.c222307585@nixpkgs.nixlore.dev>
In-Reply-To: <15751@nixpkgs.nixlore.dev>
References: <15751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15751#issuecomment-222307585
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is primarily a CLI application. Makes sense to use `buildPythonApplication` & also add it to the top-level package set.

Also, looks like the tests are not actually being run (says 0 tests run on my end).
