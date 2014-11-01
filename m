From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Dont Merge] nixos-iso: Add zfs / btrfs to supportedFilesystems
Date: Sat, 01 Nov 2014 17:38:23 +0000
Message-ID: <4213.c61376132@nixpkgs.nixlore.dev>
In-Reply-To: <4213@nixpkgs.nixlore.dev>
References: <4213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4213#issuecomment-61376132
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric This is a bug in upstream ZFS (zfsonlinux/zfs#2368) that can be very crudely worked around by making the zpool-import.service ignore failures.

However, this is not a good solution, and I've been working on and testing an extensive fix for this (along with other issues) in the past couple of weeks. Either today or tomorrow (as time allows), I will submit a PR with the proper fixes.
