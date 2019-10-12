From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lightdm: do not lock up with plymouth
Date: Sat, 12 Oct 2019 22:52:48 +0000
Message-ID: <71061.c541367704@nixpkgs.nixlore.dev>
In-Reply-To: <71061@nixpkgs.nixlore.dev>
References: <71061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71061#issuecomment-541367704
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's weird, shouldn't the display manager service have `/run/current-system/sw/bin` in `PATH`?
And for sure now there's the PAM env. Perhaps hardcoding it is an option. Hopefully harmless when it's not enabled as a service.
