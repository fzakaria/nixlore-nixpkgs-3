From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox: Segmentation fault when open a file dialog
Date: Tue, 30 Dec 2014 17:21:34 +0000
Message-ID: <5508.c68375993@nixpkgs.nixlore.dev>
In-Reply-To: <5508@nixpkgs.nixlore.dev>
References: <5508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5508#issuecomment-68375993
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

e.g. "choose a virtual appliance file" or "choose a virtual cd" in the guest settings. I assume it affects all file dialogs.

I removed ~./Virtualbox folder to see if that changes something but VB is still crashing.

Weird, running VB as root does not produce a segfault. It's the same binary `/var/setuid-wrappers/VirtualBox`
