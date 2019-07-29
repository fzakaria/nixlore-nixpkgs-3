From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux depends on utillinux
Date: Mon, 29 Jul 2019 22:24:29 +0000
Message-ID: <65363.c516185292@nixpkgs.nixlore.dev>
In-Reply-To: <65363@nixpkgs.nixlore.dev>
References: <65363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65363#issuecomment-516185292
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

util-linux is a minimal dependency as per [kernel.org docs](https://www.kernel.org/doc/html/v5.2/process/changes.html). At the time linux 4.15 wouldn't build without it, so i added it. If `utillinuxMinimal` is enough, I'm all for using it but I wouldn't blindly try it.
