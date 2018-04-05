From: "oparkins" <oparkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox-cli refuses to sync
Date: Thu, 05 Apr 2018 02:13:38 +0000
Message-ID: <35303.c378800559@nixpkgs.nixlore.dev>
In-Reply-To: <35303@nixpkgs.nixlore.dev>
References: <35303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35303#issuecomment-378800559
X-GitHub-Login: oparkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another workaround that I have found is using plain old "dropbox" in your pkgs section in your configuration.nix file. I am running Gnome3 and I do not know how it will integrate with other setups, but it allows me to run dropbox without docker.
