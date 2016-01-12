From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fglrx: fix fglrx_dri.so
Date: Tue, 12 Jan 2016 17:14:21 +0000
Message-ID: <11817.c170979129@nixpkgs.nixlore.dev>
In-Reply-To: <11817@nixpkgs.nixlore.dev>
References: <11817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11817#issuecomment-170979129
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No. With @heydojo's `patchelf` fixes it finds `fglrx_dri.so` and then seg faults.

I tried updating to the latest Crimson drivers here https://github.com/ocharles/nixpkgs/commit/60055545112fa613d2d04d6c3be18b3b70dd09f3 but I guess something is wrong, because when it launches X I just get a blank screen :(
