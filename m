From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate GNOME wayland support
Date: Mon, 04 Jun 2018 02:25:23 +0000
Message-ID: <32806.c394217657@nixpkgs.nixlore.dev>
In-Reply-To: <32806@nixpkgs.nixlore.dev>
References: <32806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32806#issuecomment-394217657
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It only partially works for me. Somehow it breaks my shell (locale or something? I'll post a screenshot later). It also seems to break gpg-agent somehow (and it's not the usual gnome-keyring thing), maybe due to it not getting a valid loginctl session?

What needs to happen to NixOS to support Wayland sessions?
