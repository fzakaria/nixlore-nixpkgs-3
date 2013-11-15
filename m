From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: Add systemd.extraConfig option for /etc/systemd/system.conf
Date: Fri, 15 Nov 2013 21:00:06 +0000
Message-ID: <1221.c28602975@nixpkgs.nixlore.dev>
In-Reply-To: <1221@nixpkgs.nixlore.dev>
References: <1221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1221#issuecomment-28602975
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed option type to types.lines for the new systemd.extraConfig option, as well as the existing services.logind.extraConfig option.

Thanks!
