From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matplotlib: declare missing runtime packages
Date: Sun, 20 Mar 2016 12:13:53 +0000
Message-ID: <13939.c198914720@nixpkgs.nixlore.dev>
In-Reply-To: <13939@nixpkgs.nixlore.dev>
References: <13939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13939#issuecomment-198914720
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do I use `python.buildEnv`? I suppose the use is similar as `buildEnv`.

```
nix-repl> python.buildEnv { extraLibs = [ python2Packages.lxml ]; }
error: attempt to call something which is not a function but a set, at (string):1:1

nix-repl> python.buildEnv 
«derivation /nix/store/6awmwpdb5s36hpkb5783h4sc7hawnfyg-python-2.7.11-env.drv»
```

edit: ok I found how to use it
