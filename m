From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: link againest libudev for linux, fix #2731
Date: Tue, 10 Jun 2014 01:42:06 +0000
Message-ID: <2784.c45565176@nixpkgs.nixlore.dev>
In-Reply-To: <2784@nixpkgs.nixlore.dev>
References: <2784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2784#issuecomment-45565176
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applications has nothing to do with udev, 
this really is a issue of libGL from mesa.
And on linux, systemd is in mesa-noglu's closure anyway.
