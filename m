From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong pulseaudio started by KDE
Date: Mon, 27 Oct 2014 12:39:13 +0000
Message-ID: <4663.c60586197@nixpkgs.nixlore.dev>
In-Reply-To: <4663@nixpkgs.nixlore.dev>
References: <4663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4663#issuecomment-60586197
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman As I said, it might be that pulseaudio is autospawned (see `/etc/pulse/client.conf`). The strange thing is that the `daemon-binary` option there (I never knew this option existed) points to the right binary… Either something is wrong with the pulse library and it ignores this option, or someone else starts pulse…
