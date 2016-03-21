From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sqlite update broke pythonPackages.sqlalchemy[7-9]
Date: Mon, 21 Mar 2016 22:51:44 +0000
Message-ID: <14026.c199523253@nixpkgs.nixlore.dev>
In-Reply-To: <14026@nixpkgs.nixlore.dev>
References: <14026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14026#issuecomment-199523253
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I openned #14110 to do some cleanup on sqlalchemy7. There still is `buildbot` that explicitly require `sqlalchemy7`.

The same work will have to be done for `sqlalchemy8` and `sqlalchemy9`.
