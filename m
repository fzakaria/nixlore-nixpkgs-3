From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eduroam SSL incompatibilities
Date: Thu, 11 Feb 2021 18:29:43 +0000
Message-ID: <67540.c777698239@nixpkgs.nixlore.dev>
In-Reply-To: <67540@nixpkgs.nixlore.dev>
References: <67540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67540#issuecomment-777698239
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer use `wpa_supplicant` but I believe this was fixed by pinning IPv4 usage. Using iwd with a manual .8021x configuration seems to be fine.
