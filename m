From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] plemora: init at 1.0.0
Date: Sat, 29 Jun 2019 19:46:35 +0000
Message-ID: <63930.c506982540@nixpkgs.nixlore.dev>
In-Reply-To: <63930@nixpkgs.nixlore.dev>
References: <63930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63930#issuecomment-506982540
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any help is highly appreciated!

```
building
warning: the VM is running with native name encoding of latin1 which may cause Elixir to malfunction as it expects utf8. Please ensure your locale is set to UTF-8 (which can be verified by running "locale" in your shell)
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
** (MatchError) no match of right hand side value: {"", 128}
    mix.exs:191: Pleroma.Mixfile.version/1
    mix.exs:7: Pleroma.Mixfile.project/0
    (mix) lib/mix/project.ex:685: Mix.Project.get_project_config/1
    (mix) lib/mix/project.ex:110: Mix.Project.push/3
    (stdlib) lists.erl:1263: :lists.foldl/3
builder for '/nix/store/jaws4pqbnkibd4r6dbazizhdiyjwfr1g-plemora-1.0.0.drv' failed with exit code 1 
```
