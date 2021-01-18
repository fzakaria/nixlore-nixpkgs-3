From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway 1.1 and swaybg
Date: Mon, 18 Jan 2021 16:00:53 +0000
Message-ID: <60434.c762338374@nixpkgs.nixlore.dev>
In-Reply-To: <60434@nixpkgs.nixlore.dev>
References: <60434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60434#issuecomment-762338374
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#109647 switches from prefixing `$PATH` with `${swaybg}/bin` to patching Sway (i.e. setting the background via Sway's configuration still works as expected but `swaybg` won't be in `$PATH` by default anymore; with the default setup this could theoretically cause regressions, e.g. with custom scripts). If anyone has concerns regarding #109647 please raise them now as otherwise we'll probably merge it soon. Thanks!
