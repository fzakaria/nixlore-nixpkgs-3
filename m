From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run Grub2 on Apple Mac machines
Date: Wed, 25 Oct 2017 15:31:17 +0000
Message-ID: <30795.c339370084@nixpkgs.nixlore.dev>
In-Reply-To: <30795@nixpkgs.nixlore.dev>
References: <30795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30795#issuecomment-339370084
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried with ```boot.loader.grub.efiInstallAsRemovable = true```?
