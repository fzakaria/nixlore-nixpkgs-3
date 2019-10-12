From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS Printers not found in GTK applications
Date: Sat, 12 Oct 2019 18:44:52 +0000
Message-ID: <69559.c541351481@nixpkgs.nixlore.dev>
In-Reply-To: <69559@nixpkgs.nixlore.dev>
References: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-541351481
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait we have since https://github.com/NixOS/nixpkgs/commit/becde6132bf4847b80666aecb619032c286cc733. I just got mixed up because of https://github.com/NixOS/nixpkgs/pull/68492 which on master probably makes that environment leak to user systemd services and dbus services.
