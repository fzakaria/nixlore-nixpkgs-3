From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux depends on utillinux
Date: Thu, 25 Jul 2019 07:20:26 +0000
Message-ID: <65363.c514928438@nixpkgs.nixlore.dev>
In-Reply-To: <65363@nixpkgs.nixlore.dev>
References: <65363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65363#issuecomment-514928438
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, if it turns out it *is* necessary, we should see if `utillinuxMinimal` would work instead, which would prevent e.g. the dep on systemd.
