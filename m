From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: switch-to-configuration script does not correctly add a boot entry when executed standalone
Date: Tue, 14 Nov 2023 08:54:17 +0000
Message-ID: <82851.c1809782395@nixpkgs.nixlore.dev>
In-Reply-To: <82851@nixpkgs.nixlore.dev>
References: <82851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82851#issuecomment-1809782395
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulling this into switch-to-configuration would also make testing much much easier. Right now this functionality is effectively provided by nixos-rebuild which expects a "written" config somewhere which makes testing unnecessarily hard.
