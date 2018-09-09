From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.flask_ldap_login: Fix build
Date: Sun, 09 Sep 2018 19:38:02 +0000
Message-ID: <46438.c419739501@nixpkgs.nixlore.dev>
In-Reply-To: <46438@nixpkgs.nixlore.dev>
References: <46438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46438#issuecomment-419739501
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the tests seem to use networking, fails in a sandbox. probably need to disable them.
