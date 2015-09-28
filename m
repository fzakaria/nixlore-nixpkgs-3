From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ihaskell fails at startup
Date: Mon, 28 Sep 2015 09:47:06 +0000
Message-ID: <10074.c143693608@nixpkgs.nixlore.dev>
In-Reply-To: <10074@nixpkgs.nixlore.dev>
References: <10074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10074#issuecomment-143693608
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m sorry, but no.

```
Sep 28 11:46:17 katara systemd[1]: Starting IHaskell notebook instance...
Sep 28 11:46:17 katara systemd[1]: Started IHaskell notebook instance.
Sep 28 11:46:18 katara bash[26423]: No Jupyter / IPython detected -- install Jupyter 3.0+ before using IHaskell.
Sep 28 11:46:18 katara bash[26423]: ihaskell:
Sep 28 11:46:18 katara bash[26423]: Ran commands:
Sep 28 11:46:18 katara bash[26423]: which jupyter
Sep 28 11:46:18 katara bash[26423]: which ipython
Sep 28 11:46:18 katara bash[26423]: Exception: ExitFailure 1
Sep 28 11:46:18 katara systemd[1]: ihaskell.service: main process exited, code=exited, status=1/FAILURE
Sep 28 11:46:18 katara systemd[1]: Unit ihaskell.service entered failed state.
Sep 28 11:46:18 katara systemd[1]: ihaskell.service failed.
```

Did you test it?
