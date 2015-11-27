From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File System / SSD Failures on Lenovo X250 (not kernel, not hardware)
Date: Fri, 27 Nov 2015 11:17:29 +0000
Message-ID: <11276.c160117790@nixpkgs.nixlore.dev>
In-Reply-To: <11276@nixpkgs.nixlore.dev>
References: <11276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11276#issuecomment-160117790
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mbakke I had the `libata.force=noncq` in my `extraModprobeConfig` and still had the issue.
