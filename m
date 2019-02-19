From: "jparris" <jparris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rtl-sdr does not install udev rules on NixOS
Date: Tue, 19 Feb 2019 03:29:56 +0000
Message-ID: <55552.c464966760@nixpkgs.nixlore.dev>
In-Reply-To: <55552@nixpkgs.nixlore.dev>
References: <55552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55552#issuecomment-464966760
X-GitHub-Login: jparris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markuskowa I did have the kernel module blacklisted but that didn't fix it. @etu suggestion of `services.udev.packages = [ pkgs.rtl-sdr ];` did fix it though.
