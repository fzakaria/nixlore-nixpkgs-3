From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop overheating caused by gnome tracker
Date: Thu, 02 Jun 2016 12:01:11 +0000
Message-ID: <15921.c223271085@nixpkgs.nixlore.dev>
In-Reply-To: <15921@nixpkgs.nixlore.dev>
References: <15921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15921#issuecomment-223271085
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this issue is already known:
https://bugs.launchpad.net/ubuntu/+source/tracker/+bug/911981

It can easily be disabled: `services.gnome3.tracker.enable = false;`
Maybe this should be a default? Don't know.
