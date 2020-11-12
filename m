From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use Pipewire to replace PulseAudio?
Date: Thu, 12 Nov 2020 23:26:48 +0000
Message-ID: <88596.c726403427@nixpkgs.nixlore.dev>
In-Reply-To: <88596@nixpkgs.nixlore.dev>
References: <88596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88596#issuecomment-726403427
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream just simplified our job a lot by generating a separate systemd service to load pulse-bridge, see https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-726402921
