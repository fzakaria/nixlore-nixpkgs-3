From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make pulseaudio optional for fluidsynth
Date: Sun, 06 Mar 2016 08:26:57 +0000
Message-ID: <3466.c192829505@nixpkgs.nixlore.dev>
In-Reply-To: <3466@nixpkgs.nixlore.dev>
References: <3466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3466#issuecomment-192829505
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu you can aways patch the packages if something bothers you, you know. :)

pa-support in fluidsynth has been optional for quite some time (except on darwin).
There is even a nixpkgs option, `pulseaudioSupport` that can be set in the config file.

close cc @jagajaga
