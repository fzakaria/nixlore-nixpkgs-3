From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.6-reportlab-3.2.0 fails to compile due to missing art_lgpl_2 lib
Date: Sat, 11 Nov 2017 11:52:40 +0000
Message-ID: <31513.c343659481@nixpkgs.nixlore.dev>
In-Reply-To: <31513@nixpkgs.nixlore.dev>
References: <31513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31513#issuecomment-343659481
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit head is 1b8c7786ee75b834a76b443381aa7033372dffae.
As mentioned above, this is on CentOS. Sandbox is disabled because I don't have root access.
Also notice that it's running from a non-standard `/share/nix` location, hence need to build from source.
