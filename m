From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia optimus: display-manager restarts on system upgrades
Date: Fri, 19 Jun 2020 04:32:14 +0000
Message-ID: <86123.c646428974@nixpkgs.nixlore.dev>
In-Reply-To: <86123@nixpkgs.nixlore.dev>
References: <86123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86123#issuecomment-646428974
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi.

> I'm not sure what's wrong here? If you're trying to switch from an disabled/sync/offload to one or the other, it won't take effect unless Xorg is restarted (and there may be segfaults because some of the binaries won't be in PATH).

To be more clear. I'm using nvidia offload everytime. Segfault happens on (almost?) every NixOS upgrade. Is it possible to do something? Because that means I need to remember to save my data before doing system upgrade.

Thanks.
