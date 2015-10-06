From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhs-userenv: add "extraBindMounts" option?
Date: Tue, 06 Oct 2015 12:34:43 +0000
Message-ID: <10204.c145842931@nixpkgs.nixlore.dev>
In-Reply-To: <10204@nixpkgs.nixlore.dev>
References: <10204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10204#issuecomment-145842931
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor done in https://github.com/NixOS/nixpkgs/commit/5897433b3173906c5cd52ba33a5a164eb3de967b, use `CHROOTENV_EXTRA_BINDS` environment variable (I changed the name you proposed to have `CHROOTENV_` as an appendix -- it's somewhat a convention for environment variables). Let's not close this until I also get to document this ^_^.
