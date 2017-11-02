From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa-noglu-17.1.8-drivers: segfault in i915_dri.so
Date: Thu, 02 Nov 2017 22:06:05 +0000
Message-ID: <30758.c341572270@nixpkgs.nixlore.dev>
In-Reply-To: <30758@nixpkgs.nixlore.dev>
References: <30758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30758#issuecomment-341572270
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the missing opengl-2.0 message is because of https://cgit.freedesktop.org/mesa/mesa/commit/?id=a1891da7c865c80d95c450abfc0d2bc49db5f678
Worked around with mesa-17.0.0-rc2, and now shotcut is starting up. :-)
