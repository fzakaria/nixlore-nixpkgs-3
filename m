From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fcitx-engines.mozc: 2.17.2313.102.1 -> 2.18.2612.102.1 and other minor fcitx packages updates
Date: Thu, 27 Apr 2017 09:48:43 +0000
Message-ID: <25237.c297667636@nixpkgs.nixlore.dev>
In-Reply-To: <25237@nixpkgs.nixlore.dev>
References: <25237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25237#issuecomment-297667636
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that the PR fixes the problem with chromium and other gtk-based applications (I tested gedit and slack)! The reason that nixos-rebuild switch wasn't working was a mistake on my part; I was under the assumption that programs.chromium.enable = true; will install chromium, and had completely forgot about installing it in my root profile.
