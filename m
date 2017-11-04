From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-prepare-root: chmod if dir already exists, fixes #22413
Date: Sat, 04 Nov 2017 15:09:55 +0000
Message-ID: <31071.c341904028@nixpkgs.nixlore.dev>
In-Reply-To: <31071@nixpkgs.nixlore.dev>
References: <31071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31071#issuecomment-341904028
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched to `install -d`. Is there a way to test this script in a prefix without running `nixos-install`?
