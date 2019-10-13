From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lightdm: do not lock up with plymouth
Date: Sun, 13 Oct 2019 17:28:00 +0000
Message-ID: <71061.c541438473@nixpkgs.nixlore.dev>
In-Reply-To: <71061@nixpkgs.nixlore.dev>
References: <71061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71061#issuecomment-541438473
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hedning I actually also tested using tty1 with lightdm and there wasn't issues. So perhaps there's something up in GDM's source or the service config.
