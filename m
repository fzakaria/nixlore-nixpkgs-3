From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos: robustness of device mounts
Date: Sat, 29 Nov 2014 14:43:05 +0000
Message-ID: <1858.c64953947@nixpkgs.nixlore.dev>
In-Reply-To: <1858@nixpkgs.nixlore.dev>
References: <1858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1858#issuecomment-64953947
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It isn't clear what mounts should be considered "critical" https://github.com/NixOS/nixpkgs/issues/2362#issuecomment-41570895, but the current behavior seems to make it more difficult to recover from these errors.
