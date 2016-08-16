From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pillow: 3.2 -> 3.3
Date: Tue, 16 Aug 2016 16:16:00 +0000
Message-ID: <17773.c240153759@nixpkgs.nixlore.dev>
In-Reply-To: <17773@nixpkgs.nixlore.dev>
References: <17773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17773#issuecomment-240153759
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you might want to check how nox-review calls...

k...

15min later: `Building in /tmp/nox-review-vdvnew6x: python35Packages.pillowfight calibre python35Packages.pelican python27Packages.sigal python27Packages.librosa hplip_3_15_9 python27Packages.mezzanine python27Packages.scikitimage python27Packages.reviewboard gazebo-headless python27Packages.pydenticon python27Packages.reportlab gnuradio python35Packages.nose_progressive python27Packages.weboob python27Packages.django_silk matrix-synapse python27Packages.basemap python35Packages.binwalk-full gnuradio-osmosdr python35Packages.django_silk python35Packages.av gazebo python35Packages.scikitimage cura winpdb python27Packages.tilestache inspectrumpython35Packages.clint impressive python27Packages.djblets asciidoc-full-with-plugins python27Packages.pillow python27Packages.av python35Packages.wxPython gazeboSimulator.gazebo7 python27Packages.qrcode grass ocropus python27Packages.python-mapnik python35Packages.mahotas printrun torchat python35Packages.internetarchive python27Packages.pelican python27Packages.taskcoach python27Packages.gplaycli python27Packages.internetarchive python27Packages.rainbowstream winswitch python27Packages.wxPython30 mailpile tribler python27Packages.robotframework-ride gnuradio-nacl python27Packages.pillowfight loxodo python27Packages.mahotas python27Packages.mwlib blockdiag jbrout playonlinux actdiag python27Packages.clint python35Packages.mezzanine python27Packages.nilearn python35Packages.librosa mcomix python27Packages.scikitlearn python27Packages.runsnakerun xpra metamorphose2 python35Packages.pilkit salut_a_toi python35Packages.fdroidserver python27Packages.mitmproxy curaLulzbot python35Packages.rainbowstream python27Packages.django_raster python27Packages.wxPython python27Packages.googleplaydownloader python27Packages.willow python27Packages.pyqtgraph gnuradio-with-packages odpdown python27Packages.seqdiag electrum python35Packages.pyopengl python35Packages.pydenticon hplip python35Packages.pyqtgraph nwdiag python27Packages.modestmaps python27Packages.aafigure python35Packages.pillow python27Packages.datadog nova python27Packages.nose_progressive python27Packages.mwlib-rl gqrx python35Packages.sigal python35Packages.python-mapnik python27Packages.pilkit python35Packages.reportlab python35Packages.scikitlearn python35Packages.basemap python27Packages.binwalk-full electrum-dash python27Packages.thumbor python35Packages.datadog python27Packages.pyopengl mirage gazeboSimulator.gazebo7-headless python35Packages.willow python35Packages.aafigure
.
.
.
these paths will be fetched (1588.68 MiB download, 4200.03 MiB unpacked)`

Hmm... That's more then my whole system... Yeah I think I'll take my chances with travis when it's little packages like this one and avoid commiting anything that will require me to invest in Intel stocks... :/ 

Thanks for the idea though. Hopefully I'll be able to put it to good use eventually :)
