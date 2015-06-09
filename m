From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-pomodoro: Fix build for 3.16
Date: Tue, 09 Jun 2015 14:42:32 +0000
Message-ID: <8243.c110385676@nixpkgs.nixlore.dev>
In-Reply-To: <8243@nixpkgs.nixlore.dev>
References: <8243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8243#issuecomment-110385676
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce your issue. Is it possible that `services.xserver.desktopManager.gnome3.sessionPath` requires a full reboot?
