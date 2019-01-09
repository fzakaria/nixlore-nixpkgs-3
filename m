From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lighttpd: Unbreak on darwin, enable tests
Date: Wed, 09 Jan 2019 21:29:16 +0000
Message-ID: <53488.c452872066@nixpkgs.nixlore.dev>
In-Reply-To: <53488@nixpkgs.nixlore.dev>
References: <53488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53488#issuecomment-452872066
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed they do: https://nix-cache.s3.amazonaws.com/log/pxwl8pny1g2fyqipcyqrqr8v1fa2r5jd-lighttpd-1.4.52.drv

I have a feeling that weak sandboxing on Darwin helps them pass.
