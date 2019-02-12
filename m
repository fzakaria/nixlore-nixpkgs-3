From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: fix config breakage introduced for configs using 'false'
Date: Tue, 12 Feb 2019 09:03:11 +0000
Message-ID: <55628.c462675655@nixpkgs.nixlore.dev>
In-Reply-To: <55628@nixpkgs.nixlore.dev>
References: <55628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55628#issuecomment-462675655
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Seems to fix aarch64 build, per manual build test on aarch64 nixos community builder (which is what I believe Borg uses, FWIW).
* Cross may not quite be right "yet", unclear if there were regressions here or not but there may have been change in behavior either way.
* Darwin failure, let's see what borg says? :)
