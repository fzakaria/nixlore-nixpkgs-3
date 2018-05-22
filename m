From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-du: init at 0.1.1
Date: Tue, 22 May 2018 10:58:59 +0000
Message-ID: <40896.c390949702@nixpkgs.nixlore.dev>
In-Reply-To: <40896@nixpkgs.nixlore.dev>
References: <40896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40896#issuecomment-390949702
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might be because the test suite runs nix (on a local, temporary store). I think the error messages come from these nix invocations. Unfortunately I can't test on MacOS. Do you think adding the option `--option sandbox false` when running the tests would help ?
otherwise I will just set `doCheck` to false on darwin.
