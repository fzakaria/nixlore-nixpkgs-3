From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Thu, 30 Jul 2020 10:48:08 +0000
Message-ID: <84232.c666293164@nixpkgs.nixlore.dev>
In-Reply-To: <84232@nixpkgs.nixlore.dev>
References: <84232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232#issuecomment-666293164
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gebner, that's weird, I get a successful build from f52e3212cb43eabc59a2fe5b026ebd7869411604. And I'm pretty sure I tested the commit where this PR diverged from master and that built too. I definetly got a successful build with pyqtwebengine v5.15 (and PyQt5.12) yesterday. 

Hydra also suggests master is good: https://hydra.nixos.org/eval/1603145?filter=pyqtwebengine&compare=1603133&full=#tabs-still-succeed

Just to be clear I'm not arguing this shouldn't or should be merged as is, just trying to help.
