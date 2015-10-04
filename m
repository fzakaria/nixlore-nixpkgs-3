From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox: Does not work since I'm on kernel 4.*, worked with 3.18.*
Date: Sun, 04 Oct 2015 21:46:21 +0000
Message-ID: <10203.c145390782@nixpkgs.nixlore.dev>
In-Reply-To: <10203@nixpkgs.nixlore.dev>
References: <10203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10203#issuecomment-145390782
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. Well I just enabled the appropriate service... which worked fine for me until the kernel got upgraded - nix should take care of the kernel module rebuild, shouldn't it?
