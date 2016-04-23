From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Oracle Java Mission Control: fix startup
Date: Sat, 23 Apr 2016 15:03:54 +0000
Message-ID: <14924.c213754692@nixpkgs.nixlore.dev>
In-Reply-To: <14924@nixpkgs.nixlore.dev>
References: <14924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14924#issuecomment-213754692
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SWT seems to create .so files dynamically under home directory:
- ~/.eclipse/com.oracle.jmc_5.5.0_1878587658_linux_gtk_x86_64/configuration/org.eclipse.osgi/322/0/.cp/libswt-gtk-4430.so
- ~/.swt/lib/linux/x86_64/libswt-pi-gtk-4430.so
