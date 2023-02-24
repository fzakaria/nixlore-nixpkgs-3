From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cron: locale to en_US.UTF-8 ... failed
Date: Fri, 24 Feb 2023 21:15:55 +0000
Message-ID: <48642.c1444506345@nixpkgs.nixlore.dev>
In-Reply-To: <48642@nixpkgs.nixlore.dev>
References: <48642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48642#issuecomment-1444506345
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What would be the correct solution? It seems that the environment variables from `/etc/set-environment` ought to be sourced somewhere. Maybe cron needs to invoke the shell it executes the jobs in a way that this gets sourced?
