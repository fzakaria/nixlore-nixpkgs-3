From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtmultimedia broken on darwin by gstreamer update
Date: Sat, 21 Apr 2018 01:30:05 +0000
Message-ID: <39289.c383257539@nixpkgs.nixlore.dev>
In-Reply-To: <39289@nixpkgs.nixlore.dev>
References: <39289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39289#issuecomment-383257539
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, I think we don't want to revert things on unstable just because things break. We call it unstable because we expect things on it to break. The nixpkgs-18.03-darwin channel has [a working qt.qtmultimedia](https://hydra.nixos.org/build/72653518) (sadly [qt.qtwebengine is still broken](https://hydra.nixos.org/build/72653343) and we should definitely cherry-pick a fix if we can find a reliable one). I definitely agree it should be a high priority to fix and hopefully someone can look into it. But if we don't let things break no one will ever fix them.
