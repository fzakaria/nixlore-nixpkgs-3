From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File System / SSD Failures on Lenovo X250 (not kernel, not hardware)
Date: Tue, 15 Dec 2015 23:47:25 +0000
Message-ID: <11276.c164937967@nixpkgs.nixlore.dev>
In-Reply-To: <11276@nixpkgs.nixlore.dev>
References: <11276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11276#issuecomment-164937967
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgeerds so far, no failures! I need to wait for another day to break the record, but I'm feeling pretty confident about this solution!

@dhess you should try `powerManagement.scsiLinkPolicy = "max_performance";` and report back!
