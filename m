From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] display/desktop managers: change enable to enums
Date: Sun, 01 May 2016 11:47:26 +0000
Message-ID: <15096.c216036662@nixpkgs.nixlore.dev>
In-Reply-To: <15096@nixpkgs.nixlore.dev>
References: <15096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15096#issuecomment-216036662
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: on the change to `displayManager`.

:-1: on the change to `desktopManager`. It is possible now to enable multiple desktops and allow the user to choose one at login. Removing this feature is a pretty serious regression.
