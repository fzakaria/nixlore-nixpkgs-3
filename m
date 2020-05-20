From: "drozdziak1" <drozdziak1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive stores absolute path to melt in configuration file
Date: Wed, 20 May 2020 18:10:18 +0000
Message-ID: <24489.c631638151@nixpkgs.nixlore.dev>
In-Reply-To: <24489@nixpkgs.nixlore.dev>
References: <24489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24489#issuecomment-631638151
X-GitHub-Login: drozdziak1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Rendering workaround
* Ask `kdenlive` to generate a script for your render.
* Open a `nix-shell -p mlt` shell in a terminal
* run `melt -progress ~/Videos/kdenlive-renderqueue/your_project.mlt`
