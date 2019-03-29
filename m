From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to mount NTFS drive from Nautilus
Date: Fri, 29 Mar 2019 20:51:55 +0000
Message-ID: <58554.c478145823@nixpkgs.nixlore.dev>
In-Reply-To: <58554@nixpkgs.nixlore.dev>
References: <58554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58554#issuecomment-478145823
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have `boot.supportedFilesystems = [ "ntfs" ]`?
