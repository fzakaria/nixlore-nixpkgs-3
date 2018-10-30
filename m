From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pbpst: init at unstable-2018-01-11
Date: Tue, 30 Oct 2018 14:49:36 +0000
Message-ID: <49459.c434331403@nixpkgs.nixlore.dev>
In-Reply-To: <49459@nixpkgs.nixlore.dev>
References: <49459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49459#issuecomment-434331403
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Synthetica9 v1.4.1 is built with tup, which expects a FUSE kernel module to be loaded; latest master is just raw Makefile.

@jtojnar Thanks; fixed.
