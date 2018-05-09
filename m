From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom: fix git integration
Date: Wed, 09 May 2018 05:52:48 +0000
Message-ID: <40163.c387627927@nixpkgs.nixlore.dev>
In-Reply-To: <40163@nixpkgs.nixlore.dev>
References: <40163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40163#issuecomment-387627927
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC there are slight difference between git in bin and git in libexec/git-core. If dugite is set up like it looks, we may want to just symlink the whole directory. BTW it would be really nice to build node-modules here with nixpkgs.nodePackages so we could share hacks like these with other packages dugite.
