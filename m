From: "aycanirican" <aycanirican@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-module: add cfg.package to hydra-evaluator path
Date: Mon, 28 Nov 2016 14:40:17 +0000
Message-ID: <20769.c263287489@nixpkgs.nixlore.dev>
In-Reply-To: <20769@nixpkgs.nixlore.dev>
References: <20769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20769#issuecomment-263287489
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it is trying to execute hydra-eval-jobset:
 
```
hydra-evaluator[8862]: timeout: failed to run command ‘hydra-eval-jobset’: No such file or directory
```
