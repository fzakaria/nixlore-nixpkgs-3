From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Packages to be orphaned (please consider adopting)
Date: Thu, 24 Dec 2026 19:18:25 +0000
Message-ID: <576945.c8043796280@nixpkgs.nixlore.dev>
In-Reply-To: <576945@nixpkgs.nixlore.dev>
References: <576945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576945#issuecomment-8043796280
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following packages will be orphaned by #605725. Please consider adopting them!

- [ ] `dnsdist`
- [ ] `dnsviz`
- [ ] `mailhog`
- [ ] `matrix-synapse-plugins.matrix-synapse-mjolnir-antispam`
- [ ] `mjolnir`
- [ ] `mycli`
- [ ] `oh-my-git`
- [ ] `protoc-gen-go`
- [ ] `protoc-gen-twirp_php`
- [ ] `python3Packages.jellyfin-apiclient-python`
- [ ] `python3Packages.proxy-tools`
- [ ] `python3Packages.pystray`
- [ ] `python3Packages.pywebview`
- [ ] `python3Packages.tlv8`

NixOS modules:

- [ ] `services.mjolnir`
- [ ] `services.pantalaimon-headless`

`protoc-gen-twirp` is also being orphaned, but has been marked broken for over a year and is a [candidate for removal](https://github.com/NixOS/nixpkgs/pull/607001).
