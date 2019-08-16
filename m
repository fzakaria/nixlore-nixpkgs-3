From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-networkd: link: Name -> OriginalName
Date: Fri, 16 Aug 2019 02:57:32 +0000
Message-ID: <66703.c521866524@nixpkgs.nixlore.dev>
In-Reply-To: <66703@nixpkgs.nixlore.dev>
References: <66703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66703#issuecomment-521866524
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see `Name` in the link section and OriginalName in the Match section. I don't have this file /etc/systemd/network/default.link since I use networkmanager but the proper fix should change /etc/systemd/network/default.link to use OriginalName in the Match section rather than Name
