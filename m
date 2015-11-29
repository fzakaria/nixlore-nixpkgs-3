From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File System / SSD Failures on Lenovo X250 (not kernel, not hardware)
Date: Sun, 29 Nov 2015 19:13:05 +0000
Message-ID: <11276.c160454176@nixpkgs.nixlore.dev>
In-Reply-To: <11276@nixpkgs.nixlore.dev>
References: <11276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11276#issuecomment-160454176
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After 2 days of stability (longest so far), I just hit the issue again. Ugh. I was really hoping that would resolve my issue.

To update: I tried putting `libata.force=noncq` in my `kernelParams`. This brought about some stability but I hit the issue after 48 hours.
