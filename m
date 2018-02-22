From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-broker: 9 -> 11
Date: Thu, 22 Feb 2018 09:12:21 +0000
Message-ID: <35325.c367614784@nixpkgs.nixlore.dev>
In-Reply-To: <35325@nixpkgs.nixlore.dev>
References: <35325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35325#issuecomment-367614784
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`linuxHeaders_4_15` was dropped in https://github.com/NixOS/nixpkgs/commit/fd0f15f11c0d2bc84d1c364f438f6301b452551c

Just replace `linuxHeaders_4_15` with `linuxHeaders` :)
