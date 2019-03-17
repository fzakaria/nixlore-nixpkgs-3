From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [soundkonverter] init at 3.0.1
Date: Sun, 17 Mar 2019 13:47:08 +0000
Message-ID: <57793.c473667418@nixpkgs.nixlore.dev>
In-Reply-To: <57793@nixpkgs.nixlore.dev>
References: <57793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57793#issuecomment-473667418
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two things remain for this:

1. audio playback (the preview function) does not work: `WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded`  
  I'm running the application under plasma, installed into a user environment, What might be problematic is the mix of release-18.09 and unstable packages. Any ideas on this, @ttuegel ?

1. After installation, `kbuildsycoca5` needs to be run for plugin discovery. Do I need to include something special for that?
