From: "scoates" <scoates@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipenv won't install on current nixpkgs-unstable
Date: Wed, 19 Feb 2020 17:41:55 +0000
Message-ID: <80087.c588349334@nixpkgs.nixlore.dev>
In-Reply-To: <80087@nixpkgs.nixlore.dev>
References: <80087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80087#issuecomment-588349334
X-GitHub-Login: scoates
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Thank you for your analysis. I do really appreciate it.)

> Unset the PYTHONPATH in your shell

Is there a good way to do this in `shell.nix`? I need it to happen after `python` and before `pipenv`, right?
