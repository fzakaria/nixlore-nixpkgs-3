From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1: fix typo that breaks resume
Date: Fri, 31 Jul 2015 06:50:32 +0000
Message-ID: <9056.c126584726@nixpkgs.nixlore.dev>
In-Reply-To: <9056@nixpkgs.nixlore.dev>
References: <9056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9056#issuecomment-126584726
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this is why resume didn't work for me on the systemd-219 branch. Picked it back 026c31dd9d6.
