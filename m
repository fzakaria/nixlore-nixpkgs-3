From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] muscle: init at 3.8.31
Date: Sun, 28 Jan 2018 10:46:12 +0000
Message-ID: <34334.c361053614@nixpkgs.nixlore.dev>
In-Reply-To: <34334@nixpkgs.nixlore.dev>
References: <34334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34334#issuecomment-361053614
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there's some shebangs that need patching. There's no `/bin/bash` which `mk` refers to. :)
