From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-plugins-bad: consider disabling zbar by default
Date: Fri, 10 Apr 2020 09:18:17 +0000
Message-ID: <84845.c611954023@nixpkgs.nixlore.dev>
In-Reply-To: <84845@nixpkgs.nixlore.dev>
References: <84845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84845#issuecomment-611954023
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder what is the best way to override the `gst-plugins-bad` passed to gnome-keysign to enable zbar.
As the derivation is passed `gst_all_1` where I didn't manage to override just the plugins-bad attribute. While it should be possible to pass all components of `gst_all_1` individually, maybe there is a better way.
