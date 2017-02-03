From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why are there two wpa_supplicant option sets?
Date: Fri, 03 Feb 2017 10:36:31 +0000
Message-ID: <22401.c277216255@nixpkgs.nixlore.dev>
In-Reply-To: <22401@nixpkgs.nixlore.dev>
References: <22401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22401#issuecomment-277216255
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supplicant isn't for wireless only. It can e.g. also be used to authenticate with 802.1x capable switches.

There has been some discussion about that issue already, and ideally they should be merged, see https://github.com/NixOS/nixpkgs/issues/19029#issuecomment-250248088.
