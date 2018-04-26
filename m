From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add top-level/overrides.nix for package overrides
Date: Thu, 26 Apr 2018 16:55:22 +0000
Message-ID: <39515.c384713353@nixpkgs.nixlore.dev>
In-Reply-To: <39515@nixpkgs.nixlore.dev>
References: <39515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39515#issuecomment-384713353
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if they need it, they should override it themselves not rely on firefox-with-audo-and-video

This related to also doing things like `assert firefox.enabledAudioAndVideo;` / meta-packages-based configuration, as I'm sure @matthewbauer has been thinking about :).
