From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Only one monitor is working when one is plugged into CPU (Intel) the other into GPU (AMD)
Date: Sat, 11 Mar 2017 14:27:07 +0000
Message-ID: <23744.c285869921@nixpkgs.nixlore.dev>
In-Reply-To: <23744@nixpkgs.nixlore.dev>
References: <23744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23744#issuecomment-285869921
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ikervagyok No problem, I understood :D
```
< aufs
< dm_log
< dm_mirror
< dm_region_hash
< intel_rapl
< isofs
< lp
< nls_utf8
< parport
< parport_pc
< ppdev
< snd_rawmidi
< snd_seq
< snd_seq_device
< snd_seq_midi
< snd_seq_midi_event
```
These are the `lsmod` results in Kubuntu that are not found in my current NixOS setup.

Should I compare the ones that are built into the kernel as well?

Also, none of them seem to be connected to video drivers.. Maybe Xorg's configuration files differ?
