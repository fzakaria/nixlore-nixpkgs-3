From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: 1.3.3 -> 2016.12
Date: Tue, 05 Sep 2017 23:22:31 +0000
Message-ID: <26680.c327330404@nixpkgs.nixlore.dev>
In-Reply-To: <26680@nixpkgs.nixlore.dev>
References: <26680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26680#issuecomment-327330404
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have another tip of how I can set QT_QPA_PLATFORM_PLUGIN_PATH correctly?

That variable should not need to be set, but you also cannot run Qt 5 packages from `nix-shell` or store paths. Is it installed into a profile somewhere?
