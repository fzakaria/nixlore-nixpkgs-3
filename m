From: "simonvandel" <simonvandel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Oracle Java Mission Control: fix startup
Date: Sat, 23 Apr 2016 15:17:43 +0000
Message-ID: <14924.c213756976@nixpkgs.nixlore.dev>
In-Reply-To: <14924@nixpkgs.nixlore.dev>
References: <14924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14924#issuecomment-213756976
X-GitHub-Login: simonvandel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. Any problems with this? What should be done?
On Apr 23, 2016 5:04 PM, "taku0" notifications@github.com wrote:

> SWT seems to create .so files dynamically under home directory:
> 
>    -
>    ~/.eclipse/com.oracle.jmc_5.5.0_1878587658_linux_gtk_x86_64/configuration/org.eclipse.osgi/322/0/.cp/libswt-gtk-4430.so
>    -
>    ~/.eclipse/com.oracle.jmc_5.5.0_1878587658_linux_gtk_x86_64/configuration/org.eclipse.osgi/322/0/.cp/libswt-pi-gtk-4430.so
> - ~/.swt/lib/linux/x86_64/libswt-pi-gtk-4430.so
> 
> —
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/14924#issuecomment-213754692
