From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Losing audio on the host when VirtualBox is installed
Date: Wed, 14 Sep 2016 07:50:38 +0000
Message-ID: <15005.c246933693@nixpkgs.nixlore.dev>
In-Reply-To: <15005@nixpkgs.nixlore.dev>
References: <15005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15005#issuecomment-246933693
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yawnt try replacing `snd_hda_intel` by `snd_hda_codec_realtek`. Also try logging out and back in.
