From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: set r-x group permissions on /var/log/journal
Date: Wed, 08 Feb 2017 13:08:21 +0000
Message-ID: <22503.c278324217@nixpkgs.nixlore.dev>
In-Reply-To: <22503@nixpkgs.nixlore.dev>
References: <22503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22503#issuecomment-278324217
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo Thank you very much for your investigation! Pushed that as 9d30099b7f6b7f5bef6abd6dc240ada3a666112c (fixed comment identation and clarified it a bit).

Hopefully when #4825 is fixed we can just have `systemd-tmpfiles` do the right thing without creating anything by ourselves.
