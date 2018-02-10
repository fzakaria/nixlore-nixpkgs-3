From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linphone: 3.10.2 -> 3.12.0
Date: Sat, 10 Feb 2018 05:57:09 +0000
Message-ID: <34800.c364628762@nixpkgs.nixlore.dev>
In-Reply-To: <34800@nixpkgs.nixlore.dev>
References: <34800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34800#issuecomment-364628762
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm `ortp` might be an optional dependency. The `linphone-daemon` binary links against `libortp`. 
https://gist.github.com/adisbladis/930eaa14d5d3ca58c1ecf4b3ec856230
