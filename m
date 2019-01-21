From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conda-shell: ping: socket: Operation not permitted
Date: Mon, 21 Jan 2019 15:25:43 +0000
Message-ID: <54401.c456110693@nixpkgs.nixlore.dev>
In-Reply-To: <54401@nixpkgs.nixlore.dev>
References: <54401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54401#issuecomment-456110693
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeps, seeing that `/run/wrappers/bin` is put in the PATH I'd think it's intended to work. 

cc @abbradar and @yegortimoshenko, they're the ones who've written most of `buildFHSUserEnv`.
