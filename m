From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frog: init at v0.13.7
Date: Wed, 16 Aug 2017 13:11:09 +0000
Message-ID: <28036.c322765976@nixpkgs.nixlore.dev>
In-Reply-To: <28036@nixpkgs.nixlore.dev>
References: <28036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28036#issuecomment-322765976
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your test seems to be not working:

```
$ nix-shell --keep-going -p languageMachines.test
bash: /nix/store/6jaydhdipi87z9i4p8czq46nj2ga04ni-frog-test: line 1: syntax error near unexpected token `('
```
