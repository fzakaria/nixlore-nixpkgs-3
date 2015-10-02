From: "Mayeu" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox and VLC segfaults related to QT_PLUGIN_PATH
Date: Fri, 02 Oct 2015 14:19:41 +0000
Message-ID: <9732.c145034482@nixpkgs.nixlore.dev>
In-Reply-To: <9732@nixpkgs.nixlore.dev>
References: <9732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9732#issuecomment-145034482
X-GitHub-Login: Mayeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK my freeze issue on other kernels than the 3.18.21 may have been bogus. It seems that after upgrading my BIOS/UEFI and the CPU microcode I don't face the freeze issue anymore with Virtualbox. (I can't be 100%, since I don't really have a deterministic way of triggering the bug.)

Anyway, I think you can safely ignore my comment about the others kernels.
