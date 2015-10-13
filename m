From: "fps" <fps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alsa-tools-1.0.29: add initial package
Date: Tue, 13 Oct 2015 10:19:48 +0000
Message-ID: <10369.c147673531@nixpkgs.nixlore.dev>
In-Reply-To: <10369@nixpkgs.nixlore.dev>
References: <10369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10369#issuecomment-147673531
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, these tools are rather specific for special soundcards. I packaged this mostly for having envy24control available for my m-audio delta66. I cannot confirm that the other bundled applications work correctly due to lack of having that specific hardware. envy24control works just fine from the result/ folder using nix-build. The rest builds fine except for the few nutcases :)

<pre>
fps@mango 12:19:30 ~/src/bld/nixpkgs (alsa-tools) $ find result/
result/
result/share
result/share/applications
result/share/applications/hdspmixer.desktop
result/share/applications/hdspconf.desktop
result/share/aclocal
result/share/aclocal/ld10k1.m4
result/share/pixmaps
result/share/pixmaps/hdspconf.png
result/share/pixmaps/hdspmixer.png
result/share/ld10k1
result/share/ld10k1/effects
result/share/ld10k1/effects/switch_6.emu10k1
result/share/ld10k1/effects/prologic.emu10k1
result/share/ld10k1/effects/mono_switch_2x2.emu10k1
result/share/ld10k1/effects/mono_switch_2.emu10k1
result/share/ld10k1/effects/simple.emu10k1
result/share/ld10k1/effects/vol_master.emu10k1
result/share/ld10k1/effects/eq10.emu10k1
result/share/ld10k1/effects/switch_2.emu10k1
result/share/ld10k1/effects/tone.emu10k1
result/share/ld10k1/effects/sto51.emu10k1
result/share/ld10k1/effects/fxbus.emu10k1
result/share/ld10k1/effects/copy_2.emu10k1
result/share/ld10k1/effects/output.emu10k1
result/share/ld10k1/effects/vol_2.emu10k1
result/share/ld10k1/effects/switch_2x2.emu10k1
result/share/man
result/share/man/man1
result/share/man/man1/envy24control.1.gz
result/share/man/man1/cspctl.1.gz
result/bin
result/bin/cspctl
result/bin/dl10k1
result/bin/hdsploader
result/bin/vxloader
result/bin/hdajacksensetest
result/bin/as10k1
result/bin/hda-verb
result/bin/ld10k1d
result/bin/init_live
result/bin/envy24control
result/bin/mixartloader
result/bin/hwmixvolume
result/bin/hdspmixer
result/bin/lo10k1
result/bin/pcxhrloader
result/bin/ld10k1
result/bin/hdspconf
result/bin/echomixer
result/bin/init_audigy_eq10
result/bin/rmedigicontrol
result/bin/us428control
result/bin/hdajackretask
result/bin/init_audigy
result/bin/sscape_ctl
result/lib
result/lib/liblo10k1.so.0.0.0
result/lib/liblo10k1.la
result/lib/liblo10k1.so
result/lib/liblo10k1.so.0
result/sbin
result/include
result/include/lo10k1
result/include/lo10k1/ld10k1_error.h
result/include/lo10k1/ld10k1_fnc.h
result/include/lo10k1/lo10k1.h
result/include/lo10k1/version.h
result/include/lo10k1/liblo10k1lf.h
result/include/lo10k1/liblo10k1.h
result/include/lo10k1/comm.h
result/include/lo10k1/liblo10k1ef.h
</pre>
