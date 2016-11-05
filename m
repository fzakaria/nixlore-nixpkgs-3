From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: warn if new release is out
Date: Sat, 05 Nov 2016 13:04:12 +0000
Message-ID: <20182.c258610203@nixpkgs.nixlore.dev>
In-Reply-To: <20182@nixpkgs.nixlore.dev>
References: <20182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20182#issuecomment-258610203
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ubuntu and Amazon Linux present a message when you SSH in.
Oh-My-Zsh executes a check every time you open a shell.

The truly challenging part would be presenting a notification to UI-only users...

A simple config option would be enough to turn this behaviour off.
