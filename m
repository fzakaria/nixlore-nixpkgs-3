From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] EDIT: nixos/stage-2-init: add systemdFlags option
Date: Fri, 27 Jun 2014 13:18:32 +0000
Message-ID: <3105.c47342050@nixpkgs.nixlore.dev>
In-Reply-To: <3105@nixpkgs.nixlore.dev>
References: <3105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3105#issuecomment-47342050
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it looks like it works for docker/libcontainer, so i think `boot.systemdFlags` is a way to go, until docker or systemd fixes these bugs.
