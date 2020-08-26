From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-browser: init at 7.1.20
Date: Wed, 26 Aug 2020 17:01:07 +0000
Message-ID: <88548.c681005006@nixpkgs.nixlore.dev>
In-Reply-To: <88548@nixpkgs.nixlore.dev>
References: <88548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88548#issuecomment-681005006
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the sandbox is indeed the problem: ` /nix/store/npfsrhkjww5q7sax7p7ijcrj3wlbrxn7-bash-4.4-p23/bin/bash: libs/copper-ui/utils/gen-res: /usr/bin/env: bad interpreter: No such file or directory` since `/usr/bin/env` is not available inside it
