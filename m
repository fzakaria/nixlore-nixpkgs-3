From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binfmt_misc support for cross compiling
Date: Sun, 07 Jan 2018 19:43:41 +0000
Message-ID: <33553.c355847024@nixpkgs.nixlore.dev>
In-Reply-To: <33553@nixpkgs.nixlore.dev>
References: <33553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33553#issuecomment-355847024
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does user mode emulation work well? I remember Rob Landley calling QEMU user mode emulation "brittle", compared to system mode. But I have no first hand experience.

Another idea could be to use QEMU system mode emulation + Nix distributed builds mechanism, if made transparent to the user. ("Oh, there is no aarch64-linux system available, let's build one and run it in QEMU.")
