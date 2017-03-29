From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Errors with fwupd
Date: Wed, 29 Mar 2017 12:52:40 +0000
Message-ID: <24376.c290080247@nixpkgs.nixlore.dev>
In-Reply-To: <24376@nixpkgs.nixlore.dev>
References: <24376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24376#issuecomment-290080247
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to set up the fwupd systemd service as well. `systemd.packages = [ pkgs.fwupd ];`
