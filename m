From: "superm1" <superm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd doesn't work for EFI updates
Date: Thu, 26 Apr 2018 02:43:27 +0000
Message-ID: <39386.c384495344@nixpkgs.nixlore.dev>
In-Reply-To: <39386@nixpkgs.nixlore.dev>
References: <39386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39386#issuecomment-384495344
X-GitHub-Login: superm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't matter if the path exists. But if the path is configured to the wrong path in bootdir then fwupd shouldn't be allowed to write to it. Systemd prevents all paths to be written to except those in that whitelist.
