From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DBus and Xfce
Date: Wed, 01 Feb 2017 12:26:17 +0000
Message-ID: <22302.c276645232@nixpkgs.nixlore.dev>
In-Reply-To: <22302@nixpkgs.nixlore.dev>
References: <22302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22302#issuecomment-276645232
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar For example, if you `strace -ff -e trace=file dbus-launch`, you will see that dbus does not look at /etc. Do you also observe that behavior ?
