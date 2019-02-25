From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: what is the default password for nixos demo ?
Date: Mon, 25 Feb 2019 18:55:27 +0000
Message-ID: <56378.c467134752@nixpkgs.nixlore.dev>
In-Reply-To: <56378@nixpkgs.nixlore.dev>
References: <56378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56378#issuecomment-467134752
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

The password should be `demo`.

From the [download page](https://nixos.org/nixos/download.html)

> ### VirtualBox appliances
>
>This is a demo appliance for VirtualBox (in OVA format) that has X11 and Plasma 5 enabled, as well as the VirtualBox guest additions. To use it, download the OVA file, open VirtualBox, run “File → Import Appliance” from the menu, select the OVA file, and click “Import”. You can then start the virtual machine. When the KDE login screen appears, you can log in as **user demo, password demo**. To obtain a root shell, run `sudo` -i in the KDE terminal (konsole).

The segment is bold is in bold, too, on the download page.

*Closing, but if there's something wrong, or it doesn't work, don't hesitate to re-open.*
