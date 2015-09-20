From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broadcom drivers don't compile with linuxPackages_4_2
Date: Sun, 20 Sep 2015 12:15:10 +0000
Message-ID: <9948.c141782054@nixpkgs.nixlore.dev>
In-Reply-To: <9948@nixpkgs.nixlore.dev>
References: <9948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9948#issuecomment-141782054
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat the error is that the `broadcom-sta` patch still fails, in the same way it did before, indicating that the alternative `nixpkgs` isn't being picked up.
/cc @cstrahan
