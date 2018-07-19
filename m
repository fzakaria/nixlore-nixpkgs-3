From: "jgm" <jgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 19 Jul 2018 19:34:27 +0000
Message-ID: <43795.c406389608@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-406389608
X-GitHub-Login: jgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already provide fully static builds of pandoc with each release, using docker and alpine.
The build process can be found in the `linux/` directory in pandoc's repository.
