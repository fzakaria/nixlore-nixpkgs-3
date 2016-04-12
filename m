From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opam missing 'unzip' runtime dependency
Date: Tue, 12 Apr 2016 22:32:08 +0000
Message-ID: <14466.c209129562@nixpkgs.nixlore.dev>
In-Reply-To: <14466@nixpkgs.nixlore.dev>
References: <14466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14466#issuecomment-209129562
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@micxjo could you open a PR instead? I'm generally in favor of being somewhat conservative about adding run-time dependencies, but it makes sense if the program truly cannot operate without it.
