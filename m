From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Tue, 08 May 2018 14:33:44 +0000
Message-ID: <39981.c387423440@nixpkgs.nixlore.dev>
In-Reply-To: <39981@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#issuecomment-387423440
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I am not sure if it is fully correct to call such packages unmaintained, as the Sage team is clearly capable and quite likely to perform maintenance on these packages if unavoidable (of course they can also drop the dependency, in which case we would find out the packages were indeed unmaintained along the way…)

On the other hand, maybe they are not worth putting in the global Python namespace, just as `liborcus` for LibreOffice lived together with it because nothing else was likely to ever use it.
