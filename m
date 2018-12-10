From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: allow `iwd` as Wi-Fi backend
Date: Mon, 10 Dec 2018 07:23:04 +0000
Message-ID: <51803.c445711854@nixpkgs.nixlore.dev>
In-Reply-To: <51803@nixpkgs.nixlore.dev>
References: <51803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51803#issuecomment-445711854
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like the same collision like the one I'm trying to prevent using the assertion for making sure `config.networking.wireless.iwd.enable` isn't enabled, just with wpa_supplicant in this case. 

Does anyone have an idea how to tackle this properly?
