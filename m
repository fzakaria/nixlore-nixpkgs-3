From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing nixos.tests.keymap.dvp test blocks channel update
Date: Sun, 28 May 2023 19:23:49 +0000
Message-ID: <41538.c1566235947@nixpkgs.nixlore.dev>
In-Reply-To: <41538@nixpkgs.nixlore.dev>
References: <41538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41538#issuecomment-1566235947
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test was renamed to `keymap.dvorak-programmer` in #119096. 

Closing since https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.keymap.dvorak-programmer.x86_64-linux/all suggests this has been running fairly clean recently (the last true failure I see is a little over 7 months ago).

Happy to reopen if I'm overreaching :)
