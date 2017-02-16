From: "rsynnest" <rsynnest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default NixOS VM Running Out of Memory
Date: Thu, 16 Feb 2017 17:37:10 +0000
Message-ID: <22696.c280402112@nixpkgs.nixlore.dev>
In-Reply-To: <22696@nixpkgs.nixlore.dev>
References: <22696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22696#issuecomment-280402112
X-GitHub-Login: rsynnest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not referring to a liveCD, I'm referring to the VirtualBox image provided by NixOS.
It is under the header "VirtualBox appliances" on http://nixos.org/nixos/download.html. Excerpt:
> VirtualBox appliances
This is a demo appliance for VirtualBox (in OVA format) that has X11 and KDE enabled, as well as the VirtualBox guest additions. To use it, download the OVA file, open VirtualBox, run “File → Import Appliance” from the menu, select the OVA file, and click “Import”. You can then start the virtual machine. When the KDE login screen appears, you can log in as user demo, password demo. To obtain a root shell, run sudo -i in the KDE terminal (konsole). 
> [VirtualBox appliance, 64-bit Intel/AMD (SHA-256)](https://d3g5gsiof5omrk.cloudfront.net/nixos/16.09/nixos-16.09.1694.019dcc3/nixos-16.09.1694.019dcc3-x86_64-linux.ova)

I also am curious if the AWS AMIs on that same page have the same issue. I doubt there is a way to submit a pull request to alter the Virtualbox OVA or the AWS AMIs
