From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: Support building with NaCl
Date: Wed, 20 Dec 2017 13:37:39 +0000
Message-ID: <8560.c353064984@nixpkgs.nixlore.dev>
In-Reply-To: <8560@nixpkgs.nixlore.dev>
References: <8560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8560#issuecomment-353064984
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PNaCl has been deprecated in favor of WebAssembly, and NaCl will soon become exclusive for Chromium OS, see:

https://blog.chromium.org/2017/05/goodbye-pnacl-hello-webassembly.html
https://developer.chrome.com/native-client/nacl-and-pnacl

Support will be removed in Q1 2018.
