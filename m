From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] handbrake: 1.1.2 -> 1.2.0
Date: Sat, 05 Jan 2019 02:51:43 +0000
Message-ID: <52453.c451621914@nixpkgs.nixlore.dev>
In-Reply-To: <52453@nixpkgs.nixlore.dev>
References: <52453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52453#issuecomment-451621914
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MP2E
Updated here `handbrake` to `1.2.0` requires `nv-codec-headers` for compilation.
The package was used internally in `ffmpeg-full`.
I moved the `nv-codec-headers` to the global NixPkgs file structure and top-level package scope.
Also updated `nv-codec-headers` `8.1.24.2` -> `8.2.15.6` if I am at it.
