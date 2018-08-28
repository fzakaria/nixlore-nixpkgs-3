From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Drop libnm-gtk
Date: Tue, 28 Aug 2018 15:22:13 +0000
Message-ID: <45707.c416628506@nixpkgs.nixlore.dev>
In-Reply-To: <45707@nixpkgs.nixlore.dev>
References: <45707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45707#issuecomment-416628506
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 mate does not seem to depend on `networkmanagerapplet`. If it requires `nm-gtk` optionally, it is not currently enabled, so removing `nm-gtk` should not matter. And if mate maintainers wanted to enable it, it would break with next nm-applet release which will likely remove `nm-gtk`.
