From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] udpt: init at 2016-02-20
Date: Sun, 02 Oct 2016 23:42:39 +0000
Message-ID: <19171.c251004336@nixpkgs.nixlore.dev>
In-Reply-To: <19171@nixpkgs.nixlore.dev>
References: <19171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19171#issuecomment-251004336
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat unintuitively, you can "fix" the build by disabling fortify hardening (which imposes use of `-O2`, triggering the build error).
