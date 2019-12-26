From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh auto-completion for packages in environment not working
Date: Thu, 26 Dec 2019 21:42:44 +0000
Message-ID: <27587.c569138101@nixpkgs.nixlore.dev>
In-Reply-To: <27587@nixpkgs.nixlore.dev>
References: <27587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27587#issuecomment-569138101
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@makefu shouldn't this be easy to fix? by just switching `autoload -U compinit && compinit` and the `for`-loop you posted?
