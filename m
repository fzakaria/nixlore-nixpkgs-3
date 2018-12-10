From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davfs2: 1.5.3 -> 1.5.4
Date: Mon, 10 Dec 2018 21:29:27 +0000
Message-ID: <50540.c445980555@nixpkgs.nixlore.dev>
In-Reply-To: <50540@nixpkgs.nixlore.dev>
References: <50540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50540#issuecomment-445980555
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can this be backported into 18.09?  There is a very annoying bug where some processes hang in disk sleep forever (https://bugs.launchpad.net/ubuntu/+source/davfs2/+bug/1538445) which is supposedly fixed by this.
