From: "Jerryx0709" <Jerryx0709@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] driftmusic: 1.7.0 -> 1.8.0
Date: Tue, 29 Dec 2026 17:46:42 +0000
Message-ID: <607686.c8194491222@nixpkgs.nixlore.dev>
In-Reply-To: <607686@nixpkgs.nixlore.dev>
References: <607686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607686#issuecomment-8194491222
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229174642.bvor6eeEeyloQyTL7ZQ-YaquIGhYWoZxDIeMl0ZngX0@z>

>Shell completions: drift --completions <shell> prints a completion script
for bash, zsh, fish, elvish or powershell.

I think we can setup the completions in `postInstall` directly
