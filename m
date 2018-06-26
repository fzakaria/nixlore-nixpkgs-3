From: "lemmarathon" <lemmarathon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux module broken
Date: Tue, 26 Jun 2018 03:27:37 +0000
Message-ID: <36648.c400166231@nixpkgs.nixlore.dev>
In-Reply-To: <36648@nixpkgs.nixlore.dev>
References: <36648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36648#issuecomment-400166231
X-GitHub-Login: lemmarathon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jpotier as a workaround, set `programs.tmux.secureSocket = false`
