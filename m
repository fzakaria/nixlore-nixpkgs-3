From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] FeedReader 2.0
Date: Sun, 25 Feb 2018 12:00:14 +0000
Message-ID: <26090.c368303583@nixpkgs.nixlore.dev>
In-Reply-To: <26090@nixpkgs.nixlore.dev>
References: <26090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26090#issuecomment-368303583
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine Actually, I think the `gnome3.dconf` needs to be in `environment.systemPackages`. Not sure why `services.dbus.packages` is not working.
