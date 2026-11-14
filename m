From: "j0lol" <j0lol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-desktop: init at 26.12.3
Date: Sat, 14 Nov 2026 18:44:24 +0000
Message-ID: <573087.c6882435237@nixpkgs.nixlore.dev>
In-Reply-To: <573087@nixpkgs.nixlore.dev>
References: <573087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573087#issuecomment-6882435237
X-GitHub-Login: j0lol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114184424.MFS41VTmX-6lowOh_pq-clmqdqlL7uB7fpfeRsgIdLY@z>

> [...] they keep revamping the way the application is built every other patch release [...] removes the Tauri build for desktop, and fully migrates to Electron 

this was a one time decision and we be stable from now on. tauri was largely unfitting for use cases that people actually cared about (screensharing with audio, wayland, performance in general) and that forced our paws into a tough situation ~sable team

> Very unstable 'stable release' I see lmao

well we are one letter away from stable after all
