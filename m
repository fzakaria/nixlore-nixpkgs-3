From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: absence of /etc/iproute2/rt_tables
Date: Fri, 20 Apr 2018 06:10:53 +0000
Message-ID: <38638.c382989681@nixpkgs.nixlore.dev>
In-Reply-To: <38638@nixpkgs.nixlore.dev>
References: <38638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38638#issuecomment-382989681
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks @volth . I like the 
`environment.etc."iproute2/rt_tables" = { text = "..."; mode = "0644"; };` (the second solution would erase my changes).
I would like to submit a PR that fixes this issue. Would adding your first suggestion to activationCommands when iproute is installed be ok ?
