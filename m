From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] softmaker-office: 972 -> 974
Date: Sun, 03 May 2020 11:51:42 +0000
Message-ID: <80793.c623098004@nixpkgs.nixlore.dev>
In-Reply-To: <80793@nixpkgs.nixlore.dev>
References: <80793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80793#issuecomment-623098004
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am starting to think it might be better to yank Softmaker Office/FreeOffice from master and move this to NUR instead. It simply breaks too often to have these packages in your system configuration.
> 
> @romildo any opinions?

Even if moved to NUR, the issue will persist. Someone would have to keep the check sums updated. I think I would keep it at nixpkgs and continue to fix it as new versions are released.
