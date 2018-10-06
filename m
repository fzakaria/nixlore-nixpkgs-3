From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WebkitGTK/NVIDIA] Epiphany sometimes doesn't display websites
Date: Sat, 06 Oct 2018 02:02:53 +0000
Message-ID: <32580.c427537835@nixpkgs.nixlore.dev>
In-Reply-To: <32580@nixpkgs.nixlore.dev>
References: <32580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32580#issuecomment-427537835
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see what you mean, thanks. I meant there is an upstream issue for the bug (making this a duplicate), and there is a workaround.
Can we improve the situation by setting `WEBKIT_DISABLE_COMPOSITING_MODE=1` in the affected packages, when running on nvidia, until it's fixed upstream? I'd be happy to prepare a PR.
