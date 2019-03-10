From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Plasma5: Use upstream xsession/wayland-session files
Date: Sun, 10 Mar 2019 09:59:09 +0000
Message-ID: <56988.c471273434@nixpkgs.nixlore.dev>
In-Reply-To: <56988@nixpkgs.nixlore.dev>
References: <56988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56988#issuecomment-471273434
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a quick test today by applying the patch on top of 19.03. 

Launching wayland session explicitly works (in fact, writing this comment from withing wayland session), but the default seession in SDDM becomes `xterm`, so you have to choose plasma explicitly.
