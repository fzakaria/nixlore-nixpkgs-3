From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia 1.0.1 PyPlot module compile fails: UndefVarError: v not defined
Date: Sat, 17 Nov 2018 15:09:10 +0000
Message-ID: <50415.c439623919@nixpkgs.nixlore.dev>
In-Reply-To: <50415@nixpkgs.nixlore.dev>
References: <50415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50415#issuecomment-439623919
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fusion809 try the same command without `--pure`, maybe? I think `--pure` might drop the X display reference from the environment.
