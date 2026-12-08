From: "rosch100" <rosch100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerchute-serial-shutdown: init at 1.6.1.301
Date: Tue, 08 Dec 2026 15:46:06 +0000
Message-ID: <566629.c7522308637@nixpkgs.nixlore.dev>
In-Reply-To: <566629@nixpkgs.nixlore.dev>
References: <566629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566629#issuecomment-7522308637
X-GitHub-Login: rosch100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208154606.H04RGdrf_BJHtqrIs4PdU-x-UktCbWzSAvDAz55w8_g@z>

FYI for Home Assistant users who install this agent: there is a custom integration that talks to the PowerChute Serial Shutdown web UI (default HTTPS port 6547) and exposes sensors / optional shutdown helpers in HA:

https://github.com/rosch100/ha-powerchute

Not required for this packaging PR — just a cross-link in case someone lands here looking for HA monitoring of PCSS.
