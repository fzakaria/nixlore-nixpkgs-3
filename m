From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Meson/ninja setup hooks
Date: Tue, 22 Aug 2017 17:24:03 +0000
Message-ID: <28444.c324095302@nixpkgs.nixlore.dev>
In-Reply-To: <28444@nixpkgs.nixlore.dev>
References: <28444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28444#issuecomment-324095302
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qtwebengine is still building, but I think they're all working now!

Edit: qtwebengine fails on install, I'll fix that...
Edit2: I added another commit to fix qtwebengine.

@yorickvP I think this is a separate issue as it doesn't really depend on the setup hook.
