From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: account for mount points & devices with spaces & tabs in the name
Date: Sat, 02 Feb 2019 09:44:03 +0000
Message-ID: <50234.c459951343@nixpkgs.nixlore.dev>
In-Reply-To: <50234@nixpkgs.nixlore.dev>
References: <50234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50234#issuecomment-459951343
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried any other special characters (http://www.asciitable.com/)?

Assuming the format is the same as `fstab`, at least `tab` would need special attention (http://man7.org/linux/man-pages/man5/fstab.5.html). The `/proc` manpage doesn't give additional info (http://man7.org/linux/man-pages/man5/proc.5.html).
