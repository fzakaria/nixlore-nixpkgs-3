From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm : QtQuick is not installed
Date: Tue, 05 Jan 2016 23:45:12 +0000
Message-ID: <12132.c169170945@nixpkgs.nixlore.dev>
In-Reply-To: <12132@nixpkgs.nixlore.dev>
References: <12132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12132#issuecomment-169170945
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cat /etc/os-release says :

``` NAME=NixOS
ID=nixos
VERSION="16.03.git.c1be9baM (Emu)"
VERSION_ID="16.03.git.c1be9baM"
PRETTY_NAME="NixOS 16.03.git.c1be9baM (Emu)"
HOME_URL="http://nixos.org/"
```

I do not have KDE 5 enabled. My understanding is that sddm can be used with desktops other than KDE 5. I was hoping it was the case in NixOS. I was testing to see whether sddm would even start because it would not start for me due to issues I had with ati-drivers.
