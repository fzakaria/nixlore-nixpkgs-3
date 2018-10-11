From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn plugins: use absolute paths to configuration gui
Date: Thu, 11 Oct 2018 16:54:44 +0000
Message-ID: <47212.c429033634@nixpkgs.nixlore.dev>
In-Reply-To: <47212@nixpkgs.nixlore.dev>
References: <47212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47212#issuecomment-429033634
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems it was not. The basic NetworkManager functionality is broken and it should be backported IMHO.

I created a backport to 18.09 PR here: https://github.com/NixOS/nixpkgs/pull/48220
