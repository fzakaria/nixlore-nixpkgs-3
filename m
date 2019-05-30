From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OBS-Studio: Stage is transparent under Wayland (sway)
Date: Thu, 30 May 2019 06:42:15 +0000
Message-ID: <62244.c497223254@nixpkgs.nixlore.dev>
In-Reply-To: <62244@nixpkgs.nixlore.dev>
References: <62244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62244#issuecomment-497223254
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having a heck of a time figuring out what's going on, might just be Qt being weird? Depending on what scale output is, if I have restarted Sway recently, OBS behaves differently and oddly.

For example, right now, I'm opening it with `env QT_QPA_PLATFORM=wayland obs` and it says as much in the log, yet it's clearly opening in Xwayland and crashes if I call `pkill Xwayland`. Bizarre.

![output](https://user-images.githubusercontent.com/327028/58613831-98e88e80-826b-11e9-9fe6-1a5c727b0624.png)
