From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to enforce ordering of programs.ssh.extraConfig ?
Date: Mon, 15 Oct 2018 10:48:49 +0000
Message-ID: <48456.c429801767@nixpkgs.nixlore.dev>
In-Reply-To: <48456@nixpkgs.nixlore.dev>
References: <48456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48456#issuecomment-429801767
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you looked at `mkOrder`? I don't know that it really scales but seems relevant nonetheless.
