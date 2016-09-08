From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: [WIP] new version and socket activation
Date: Thu, 08 Sep 2016 12:12:38 +0000
Message-ID: <18382.c245578103@nixpkgs.nixlore.dev>
In-Reply-To: <18382@nixpkgs.nixlore.dev>
References: <18382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18382#issuecomment-245578103
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It depends on the outcome of https://github.com/NixOS/nixpkgs/issues/16514

If we decide to restart dbus on upgrade, I'd like to have this included since it improves the impact of restart.
