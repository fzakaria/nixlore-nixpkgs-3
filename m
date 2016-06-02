From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop overheating caused by gnome tracker
Date: Thu, 02 Jun 2016 12:05:10 +0000
Message-ID: <15921.c223271858@nixpkgs.nixlore.dev>
In-Reply-To: <15921@nixpkgs.nixlore.dev>
References: <15921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15921#issuecomment-223271858
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try the workaround mentioned in the bug report:

> gsettings set org.freedesktop.Tracker.Miner.Files crawling-interval -2
> gsettings set org.freedesktop.Tracker.Miner.Files enable-monitors false
> tracker-control -r

?

I don't use this service, but it really sounds to me like it shouldn't be enabled by default if this is what it ends up doing ...
