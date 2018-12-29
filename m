From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udev rules to support U2F security keys
Date: Sat, 29 Dec 2018 14:47:06 +0000
Message-ID: <53036.c450497783@nixpkgs.nixlore.dev>
In-Reply-To: <53036@nixpkgs.nixlore.dev>
References: <53036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53036#issuecomment-450497783
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a package `libu2f-host`, which installs the `udev` rules. It should be sufficient to add that to your config via  `services.udev.packages = [ pkgs.libu2f-host ];` to install the necessary `udev` rules? What would be motivation to add the `udev` rules as standalone package to nixpkgs?
