From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa-noglu-17.1.8-drivers: segfault in i915_dri.so
Date: Wed, 01 Nov 2017 15:39:43 +0000
Message-ID: <30758.c341144254@nixpkgs.nixlore.dev>
In-Reply-To: <30758@nixpkgs.nixlore.dev>
References: <30758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30758#issuecomment-341144254
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be enough to override just `mesa_drivers`.  That way you won't need to rebuild almost anything.
