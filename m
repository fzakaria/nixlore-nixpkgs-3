From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meltdown and Spectre Patches for nixOS
Date: Wed, 10 Jan 2018 12:21:23 +0000
Message-ID: <33689.c356586936@nixpkgs.nixlore.dev>
In-Reply-To: <33689@nixpkgs.nixlore.dev>
References: <33689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33689#issuecomment-356586936
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The AMIs now contain the kpti patch (6bbd67d45aaebbca0140384ea871c03c42d18277). This can be verified by running `dmesg | grep isolation`.

 AFAIK the microcode updates don't apply to VMs since only the host can apply microcode updates.
