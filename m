From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Thu, 05 Feb 2015 09:11:58 +0000
Message-ID: <5071.c73015431@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-73015431
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before inspecting coredumps, just using strace might be more efficient (to see what resources are accessed right before the crash).
