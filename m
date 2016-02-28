From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Sun, 28 Feb 2016 20:08:06 +0000
Message-ID: <7701.c189936058@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-189936058
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently merged locally (5e26e69 from master with glibc-2.23 and other stuff added on top), and the only thing I didn't quickly resolve correctly was the KDE stuff. I've been running most of my system on it since then.

However, note that there is still more mass-rebuild stuff that might be squeezed into 16.03, e.g. binutils update and gcc-5 https://github.com/NixOS/nixpkgs/issues/909#issuecomment-189893753
