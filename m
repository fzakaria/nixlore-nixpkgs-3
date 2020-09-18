From: "solna86" <solna86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Have git ask password in the terminal as the default option.
Date: Fri, 18 Sep 2020 18:14:42 +0000
Message-ID: <24311.c695013980@nixpkgs.nixlore.dev>
In-Reply-To: <24311@nixpkgs.nixlore.dev>
References: <24311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24311#issuecomment-695013980
X-GitHub-Login: solna86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@operator-name `programs.ssh.askPassword = "";` doesn't work for me anymore. I need to set `SSH_ASKPASSWORD=''` in `.bashrc`.

Furthermore, `x11-ssh-askpass` seems broken and freezes my X sesssion (a minimal setup with StumpWM). This used to work fine too.

I spent sometime looking into NixPkgs, but I can't find the commit that has caused this.
