From: "0009-0009-1013-986X" <0009-0009-1013-986X@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package abrt & co.
Date: Tue, 20 May 2025 17:41:34 +0000
Message-ID: <40550.c2895307782@nixpkgs.nixlore.dev>
In-Reply-To: <40550@nixpkgs.nixlore.dev>
References: <40550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40550#issuecomment-2895307782
X-GitHub-Login: 0009-0009-1013-986X
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/issues/40550#issuecomment-2240259358

Per [`discourse.nixos.org/t/64482`](https://discourse.nixos.org/t/is-gnome-abrt-or-an-equivalent-coredump-trace-report-wizard-available/64482?u=rokejulianlockhart), this is much of the reason I've yet to try transferring to NixOS from Fedora. Even when using Plasma, Dr Konqi just isn't equivalent, even for what few applications and crash types it does support. When it doesn't invoke, the Crashed Process Viewer does provide `gnome-abrt`'s retroactive backtrace generation support, but doesn't provide the semi-automatic environment information acquisition that openSUSE's `supportconfig` does, which `gnome-abrt` does (much less submission).
