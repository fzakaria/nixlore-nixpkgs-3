From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorepeat module: init
Date: Fri, 26 Feb 2016 16:48:21 +0000
Message-ID: <13474.c189366587@nixpkgs.nixlore.dev>
In-Reply-To: <13474@nixpkgs.nixlore.dev>
References: <13474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13474#issuecomment-189366587
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configuring these things via X server command line flags is kind of medieval. I mean, you would have to restart the X server to make the change take effect. A modern desktop environment provides nicer ways to configure this (e.g. KDE System Settings -> Input Devices -> Keyboard). Of course that's not declarative, but NixOS in general does not manage user settings. Might be a job for NixUP though (#9250).
