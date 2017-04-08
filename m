From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mysqlBackup don't work with default settings
Date: Sat, 08 Apr 2017 09:10:40 +0000
Message-ID: <24728.c292705614@nixpkgs.nixlore.dev>
In-Reply-To: <24728@nixpkgs.nixlore.dev>
References: <24728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24728#issuecomment-292705614
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code is from 2009 and I do not see, where a password is set. It also uses cron instead of systemd timer. I suppose it needs a major overhaul.
