From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] if users.mutableUsers is false, require root password to be set
Date: Mon, 15 Dec 2014 10:02:22 +0000
Message-ID: <5329.c66972002@nixpkgs.nixlore.dev>
In-Reply-To: <5329@nixpkgs.nixlore.dev>
References: <5329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5329#issuecomment-66972002
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I second that. @iElectric what if I don't want to use passwords at all? Currently all of our servers are running NixOS with `users.mutableUsers = false;` and only SSH keys to login for normal users. `root` can't login via SSH at all. The admin user has `sudo` privileges with no password. We don't like using passwords for production servers because we think they increase points of attack.
