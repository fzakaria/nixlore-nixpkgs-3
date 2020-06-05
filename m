From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-wlr: init at 0.1.0
Date: Fri, 05 Jun 2020 11:56:38 +0000
Message-ID: <83485.c639436288@nixpkgs.nixlore.dev>
In-Reply-To: <83485@nixpkgs.nixlore.dev>
References: <83485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83485#issuecomment-639436288
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tested this out - but can't get it to work with either Firefox or Chromium. I'm guessing because neither are currently compiled with pipewire support, correct?

This is correct for Firefox, it needs a patch from Fedora, which is in a PR for nixpkgs at #84233.

As for Chromium 73+ the Arch wiki says the feature is behind the `enable-webrtc-pipewire-capturer
` flag, but I personally can't see it.
