From: "giacomocariello" <giacomocariello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Wed, 30 Oct 2019 23:03:19 +0000
Message-ID: <53901.c548148907@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#issuecomment-548148907
X-GitHub-Login: giacomocariello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've recently tested on HP Microserver Gen10 with positive result. sbsign whines several times that "gaps between PE/COFF sections?", but apparently it's not a problem.
