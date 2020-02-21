From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty won't start - found no glX extensions
Date: Fri, 21 Feb 2020 10:22:45 +0000
Message-ID: <80702.c589592413@nixpkgs.nixlore.dev>
In-Reply-To: <80702@nixpkgs.nixlore.dev>
References: <80702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80702#issuecomment-589592413
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should load at least one graphics driver from `/run/opengl-driver/lib/dri` (`i915_dri.so` in my case). It does not do so on your machine. I am not an expert on graphic cards but somebody else might able to help you if you also share your details on your graphic card (Nvidia, Intel integrated graphic card etc).
