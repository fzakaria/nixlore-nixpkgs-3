From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dropbox: new module
Date: Wed, 22 Apr 2020 04:53:34 +0000
Message-ID: <85699.c617548874@nixpkgs.nixlore.dev>
In-Reply-To: <85699@nixpkgs.nixlore.dev>
References: <85699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85699#issuecomment-617548874
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   Upstream service file would be indeed nicer. How do other distros handle
>   this?

Neither dropbox nor maestral upstream carry systemd units.

In maestral's case it's been on my list for a long time but until that happens, we'll need to handle it here.
