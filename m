From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Revert jack2 to the v1.9.10 release
Date: Mon, 31 Aug 2015 18:18:20 +0000
Message-ID: <9470.c136451467@nixpkgs.nixlore.dev>
In-Reply-To: <9470@nixpkgs.nixlore.dev>
References: <9470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9470#issuecomment-136451467
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it takes no modification that seems fine. I'll have to test this
building against pulseaudio.

On Mon, Aug 31, 2015, 11:15 goibhniu notifications@github.com wrote:

> I've tested reverting jack2 to v1.9.10 by building:
> 
> nix-build -A mpd -A kde5.ktp-filetransfer-handler -A dirt -A mailnag -A
> 3dfsb -A a2jmidid -A kde4.kdenlive -A bristol -A
> kde4.telepathy.contact_runner -A sound-juicer -A linuxsampler -A rili -A
> liferea -A fluidsynth -A rakarrack -A python34Packages.rtmidi -A empathy -A
> kde5.ktp-accounts-kcm -A gnash -A guitarix -A tetraproc -A jaaa -A synthv1
> -A mlt-qt5 -A simutrans_binaries -A openxcom -A RhythmDelay -A
> ballAndPaddle -A freewheeling -A milkytracker -A castle_combat -A qtractor
> -A gst_all_1.gst-vaapi -A pulseaudioFull -A kde5.krfb -A alsaPluginWrapper
> -A kde4.telepathy.send_file -A e19.rage -A
> kde4.telepathy.kded_integration_module -A xsynth_dssi -A ufoai -A calf -A
> telepathy_qt -A kde5.ktp-kded-module -A puredata -A jack_rack -A freeciv -A
> kde4.krfb -A ocamlPackages.ocamlsdl -A kde5.ktp-auth-handler -A
> jack_capture -A onscripter-en -A extremetuxracer -A zexy -A zandronum-bin
> -A constant-detune-chorus -A moc -A kde5.ktp-text-ui -A bitmeter -A
> guile-sdl -A qsynth -A jackmeter -A kd e4.telepathy.call_ui -A solfege -A
> d2x_rebirth -A kde4.kdenetwork -A tennix -A frescobaldi -A
> kde4.telepathy.auth_handler -A faust2jack -A dssi -A gnome3.gnome-music -A
> chocolateDoom -A gl117 -A musescore -A pithos -A x42-plugins -A CompBus -A
> VoiceOfFaust -A python33Packages.rtmidi -A kde4.telepathy.contact_list -A
> trackballs -A liquidsoap -A sooperlooper -A sonic-visualiser -A cyclone -A
> artyFX -A mrpeach -A freedink -A brasero -A zod -A vmpk -A puremapping -A
> qjackctl -A kodiPlain -A kde5.ktp-common-internals -A distrho -A
> zynaddsubfx -A helmholtz -A eternity -A mhwaveedit -A
> kde4.telepathy.filetransfer_handler -A kde5.ktp-send-file -A aubio -A lash
> -A kde5.krdc -A farstream -A openlierox -A simplescreenrecorder -A renpy -A
> kde4.telepathy.accounts_kcm -A SDL_mixer -A kde4.telepathy.common_internals
> -A wesnoth -A pingus -A asc -A jack_oscrolloscope -A
> kde5.ktp-contact-runner -A liquidwar -A crrcsim -A drumkv1 -A samplv1 -A
> njam -A supercollider_scel -A timidity -A zam-plugins -A x moto -A mednafen
> -A ingen -A xfce.parole -A python27Packages.rtmidi -A vectoroids -A
> foo-yc20 -A supercollider -A impressive -A seq24 -A warmux -A d1x_rebirth
> -A instead -A kde4.telepathy.text_ui -A maxlib -A pygame -A pitivi -A
> MBdistortion -A rosegarden -A jamp -A timbreid -A jack2Full -A libjack2 -A
> ardour -A ardour3 -A CharacterCompressor -A gnome3.cheese -A alsaPlugins -A
> pypyPackages.rtmidi -A kde5.kdenlive -A kde5.ktp-approver -A
> telepathy_farstream -A kodi -A teetertorture -A simutrans -A gnome3.totem
> -A lincity_ng -A setbfree -A naev -A hydrogen -A LazyLimiter -A drumgizmo
> -A kde5.ktp-contact-list -A odamex -A kde4.telepathy.desktop_applets -A gav
> -A darkice -A QmidiNet -A kde4.krdc -A yoshimi -A kde4.telepathy.approver
> -A fish-fillets-ng -A gst_all_1.gst-plugins-bad -A faust2jaqt -A jalv -A
> libretro.scummvm -A ffmpeg-full -A telepathy_qt5 -A rkrlv2 -A widelands -A
> gajim -A ffadoFull -A lmms -A sauerbraten -A mlt-qt4 -A egoboo
> 
> Apart from an unrelated download issue with helmholtz everything builds
> fine, so I'll go ahead and revert it in master and release-15.09.
> 
> If any issues do arise, I'm happy to add a snapshot of jack2-git for those
> packages.
> 
> I hope that's OK with you too @wkennington
> https://github.com/wkennington.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9470#issuecomment-136450906.
