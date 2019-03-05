From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken screen locker
Date: Tue, 05 Mar 2019 12:08:54 +0000
Message-ID: <56195.c469656734@nixpkgs.nixlore.dev>
In-Reply-To: <56195@nixpkgs.nixlore.dev>
References: <56195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56195#issuecomment-469656734
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A combination of the above solutions worked for me. 

`systemctl restart display-manager.service` and removing every package installed via nix-env.

Thanks for the information.
