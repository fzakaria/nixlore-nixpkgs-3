From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa-noglu-17.1.8-drivers: segfault in i915_dri.so
Date: Fri, 03 Nov 2017 22:23:34 +0000
Message-ID: <30758.c341841889@nixpkgs.nixlore.dev>
In-Reply-To: <30758@nixpkgs.nixlore.dev>
References: <30758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30758#issuecomment-341841889
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ended up with an override for activating the classic i915 dri driver and enabling GL 2.0, which works for me (running shotcut). https://gist.github.com/5c5e50c48d11fcc2e62f00f44719b603

And there is hope that the bug in the i915g driver will be fixed upstream.
