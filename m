From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimshot: init at 2020-05-08
Date: Fri, 15 May 2020 11:34:43 +0000
Message-ID: <87831.c629185739@nixpkgs.nixlore.dev>
In-Reply-To: <87831@nixpkgs.nixlore.dev>
References: <87831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87831#issuecomment-629185739
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this still fails in `nix-shell --pure` due to missing some context
  failure output
```
error: XDG_RUNTIME_DIR not set in the environment.
failed to create display
error: XDG_RUNTIME_DIR not set in the environment.
Failed to connect to a Wayland server
error: XDG_RUNTIME_DIR not set in the environment.
failed to create display
Error: Clipboard error
```
i'm not sure if this is avoidable though
