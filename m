From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: build from source
Date: Thu, 02 Nov 2017 22:44:45 +0000
Message-ID: <31137.c341580021@nixpkgs.nixlore.dev>
In-Reply-To: <31137@nixpkgs.nixlore.dev>
References: <31137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31137#issuecomment-341580021
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a few other fixes: switched file layout/naming, added another patch to completely disable auto-update functionality along with passing `--without-update` flag, added assertion to `fetchNodeModules`, fixed locale support.
