From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-iso9660-image: produce stable GPT disk GUID
Date: Tue, 26 Nov 2019 09:49:55 +0000
Message-ID: <74174.c558550807@nixpkgs.nixlore.dev>
In-Reply-To: <74174@nixpkgs.nixlore.dev>
References: <74174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74174#issuecomment-558550807
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like the isohybrid from Syslinux can be removed entirely

Good find - looks like the needed xorriso flags were already being passed in. My laptop can indeed still boot from the iso-written-to-USBdisk with `isohybrid` skipped entirely. Updated the PR.
