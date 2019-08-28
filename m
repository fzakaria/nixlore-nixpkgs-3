From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clonehero: init at 0.23.2.2
Date: Wed, 28 Aug 2019 20:34:22 +0000
Message-ID: <67643.c525911400@nixpkgs.nixlore.dev>
In-Reply-To: <67643@nixpkgs.nixlore.dev>
References: <67643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67643#issuecomment-525911400
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have other problems you can try running `strace /nix/store/zmxy4v4x3165bv3pm2vigwjxy9n4l8v9-clonehero-user-wrapper`.

This will show if some libraries failed to load, or some expected file is missing. I used this to find the runtime dependencies and fix text rendering issues on the keybinding configuration screen.
