From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terra: 2016-01-06 -> 2016-06-09
Date: Thu, 16 Jun 2016 12:12:57 +0000
Message-ID: <16237.c226467455@nixpkgs.nixlore.dev>
In-Reply-To: <16237@nixpkgs.nixlore.dev>
References: <16237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16237#issuecomment-226467455
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually, it's not necessary to explicitly move left-overs into `$out`; the setup hook should do that for you.
I usually let `out` either be for object files or binaries, depending on which are the "primary" objects of the package and what makes sense to want to install separately.
