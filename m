From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't enable user service: Too many levels of symbolic links
Date: Sun, 29 May 2016 18:50:15 +0000
Message-ID: <15806.c222376305@nixpkgs.nixlore.dev>
In-Reply-To: <15806@nixpkgs.nixlore.dev>
References: <15806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15806#issuecomment-222376305
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, systemctl enable/disable isn't supported at all in nixos (also for system level services). Which services are enabled is determined by what's in configuration.nix (to have the "declarative" property)
