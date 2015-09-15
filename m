From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problem connecting to Eduroam with NetworkManager
Date: Tue, 15 Sep 2015 17:34:47 +0000
Message-ID: <9878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9878
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I can't connect to the Eduroam network with NixOS, even though i can with all other distros (Debian, Arch, Gentoo, Ubuntu). I know the issue[1] is already known, but the resolution is not (yet) satisfactory for me.

I'm trying to get people from my university to try NixOS, but without a working Eduroam no one will consider trying/using it. If this is not a NixOS issue, then tell me what to tell/write our IT-Department so they can fix our Eduroam. Currently i only know that this is the config[2] that should work.

ikervagyok

p.s.: I'm using unstable/master, didn't try my old wpa_supplicant.conf yet, but i will, shortly (I would still prefer a working NetworkManager)
[1] https://github.com/NixOS/nixpkgs/issues/8332
[2] http://www.zid.tuwien.ac.at/tunet/wlan/anleitungen/eduroam_linux/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9878
