From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Re-implement python-wrapper with buildEnv.
Date: Thu, 03 Oct 2013 19:17:11 +0000
Message-ID: <834.c25649620@nixpkgs.nixlore.dev>
In-Reply-To: <834@nixpkgs.nixlore.dev>
References: <834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/834#issuecomment-25649620
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-instantiate -A pythonFull
warning: you did not specify `--add-root'; the result might be removed by the garbage collector
/nix/store/szx7rlarr6yl1dmgc7ld22aj93490yha-python-2.7.5-wrapper.drv
```

You seem to get a different path, are you using a different nixpkgs/do you have a config.nix?
