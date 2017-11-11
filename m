From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-bash-completions: init at 0.1
Date: Sat, 11 Nov 2017 15:14:42 +0000
Message-ID: <31518.r75933971@nixpkgs.nixlore.dev>
In-Reply-To: <31518@nixpkgs.nixlore.dev>
References: <31518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31518#pullrequestreview-75933971
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds, works.

However, at least when sourced directly, when TAB is pressed, it prints an error to the console:

```
[chronos@yegatool:~/Desktop/result/share/bash-completion/completions]$ nix-store --quebash: /home/chronos/log/nix: No such file or directory
ry
```

This is not a problem with the derivation, which is why I approve it, but something to be fixed in the completion script itself.

Reviewed-by: lukateras <lukateras@users.noreply.github.com>
