From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Tue, 13 Sep 2016 15:28:17 +0000
Message-ID: <18315.c246720190@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-246720190
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used it a lot, to provide dev environments, which updates all-at-once on system rebuild

@domenkozar would be nice to refactor myEnvFun to myInteractiveShell, to allow create load-env-xxx which just provide custom PATH and other vars, with custom set of packages. (and kick all other stuff out of myEnvFun)
