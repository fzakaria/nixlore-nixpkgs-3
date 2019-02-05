From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: install completions
Date: Tue, 05 Feb 2019 21:59:15 +0000
Message-ID: <55282.c460820558@nixpkgs.nixlore.dev>
In-Reply-To: <55282@nixpkgs.nixlore.dev>
References: <55282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55282#issuecomment-460820558
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all thanks a lot for this!

Bash completion works perfectly fine, but I only got ZSH working after running `source /run/current-system/sw/share/zsh/site-functions/_kitty` in the test VM.

Do you have an idea how to get ZSH working as well? Unless I can do some further digging to get ZSH completions working.
