From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [wip] Darwin fixes
Date: Tue, 08 Mar 2016 16:58:14 +0000
Message-ID: <13727.c193866753@nixpkgs.nixlore.dev>
In-Reply-To: <13727@nixpkgs.nixlore.dev>
References: <13727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13727#issuecomment-193866753
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl I'm getting that too now. You can manually edit the file to comment out AVAILABLE_MAC_OS_X_VERSION_10_10_AND_LATER and everything works ok.

I think it has to do with IOKit being 10.10 but Libsystem is still at 10.9. Not a nice fix for it...
