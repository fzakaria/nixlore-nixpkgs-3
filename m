From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] https-dns-proxy: init at unstable-20200419
Date: Sun, 01 Mar 2020 09:48:12 +0000
Message-ID: <81365.c593076887@nixpkgs.nixlore.dev>
In-Reply-To: <81365@nixpkgs.nixlore.dev>
References: <81365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81365#issuecomment-593076887
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering that `networking.enableIPv6` is true by default, and it's far more probable to encounter a IPv4-only network rather than IPv6-only network, setting the local `enableIPv6` option to `false` by default makes sense, indeed.

(And maybe it should be called `useIPv6`, or even `connectViaIPv6`.)
