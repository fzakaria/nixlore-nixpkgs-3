From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add MuseScore 1.3.
Date: Fri, 12 Sep 2014 13:07:53 +0000
Message-ID: <4049.c55399977@nixpkgs.nixlore.dev>
In-Reply-To: <4049@nixpkgs.nixlore.dev>
References: <4049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4049#issuecomment-55399977
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# I get this:

$ mscore
ALSA lib pcm_dmix.c:1022:(snd_pcm_dmix_open) unable to open slave
ALSA lib pcm.c:2282:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.rear
ALSA lib pcm.c:2282:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.center_lfe
ALSA lib pcm.c:2282:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.side
ALSA lib pcm_route.c:947:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_dmix.c:1022:(snd_pcm_dmix_open) unable to open slave
registerPlugin: add action idx 5
Load plugin: no menu property
preferences.checkUpdateStartup: 168

# lastupdate: 12.09.2014 15:03:42.866

I'm using KDE too, 4.12.4. The plugins work. I tried 'Note names' and 'Color notes'.
I have with and without installed qt developer tools. Both situations work.

$ nix-env -q|grep kde
kde-dev-scripts-4.12.4
kdelibs-4.12.4
kdepim-4.12.4
kdepim-runtime-4.12.4
