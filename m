From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: Add test
Date: Wed, 04 Oct 2017 00:33:47 +0000
Message-ID: <30060.c334018134@nixpkgs.nixlore.dev>
In-Reply-To: <30060@nixpkgs.nixlore.dev>
References: <30060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30060#issuecomment-334018134
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, `pkgs.mysql` is actually mariadb, so we're testing mariadb in the mysql test. So we don't need this test. This confusing situation needs some major cleanup for 18.03.
