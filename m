From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mullvad VPN module
Date: Tue, 21 Jan 2020 20:46:34 +0000
Message-ID: <78199.c576873734@nixpkgs.nixlore.dev>
In-Reply-To: <78199@nixpkgs.nixlore.dev>
References: <78199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78199#issuecomment-576873734
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks fine, and I agree with you mullvad is mostly useless without a service. There is kinda a duplication of work, because I'm still waiting for #70762 (a pull request I made long time ago for mullvad service) to be merged, but what can you do.

There are some parts I like more in your version (definitely usage of `mkEnableOption`, that much I can tell), and some parts I like better in my version, but I would need to spend some time to which parts are better in which PR (doesn't help I'm biased for my own PR, because I made it). Feel free to take a look at #70762, maybe it will provide some inspiration.
