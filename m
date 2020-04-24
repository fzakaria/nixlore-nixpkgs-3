From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use Open Watcom to build VirtualBox BIOS
Date: Fri, 24 Apr 2020 09:55:16 +0000
Message-ID: <85772.c618918131@nixpkgs.nixlore.dev>
In-Reply-To: <85772@nixpkgs.nixlore.dev>
References: <85772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85772#issuecomment-618918131
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The integration test currently fails, but I think it also happens for the vanilla VirtualBox. I'll look into this and maybe convert it to the Python test driver on the way.

I just merged in https://github.com/NixOS/nixpkgs/pull/85556 - you might want to rebase this PR on top of these changes.
