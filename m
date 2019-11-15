From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add introspection files to the libpulseaudio package
Date: Fri, 15 Nov 2019 17:09:31 +0000
Message-ID: <73463.c554445752@nixpkgs.nixlore.dev>
In-Reply-To: <73463@nixpkgs.nixlore.dev>
References: <73463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73463#issuecomment-554445752
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It ought to be sufficient to add `gobject-introspection` to PulseAudioʼs `nativeBuildInputs` and `--enable-introspection` to `configureFlags`.
