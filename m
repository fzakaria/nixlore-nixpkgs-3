From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nicotine-plus: 1.4.1 -> unstable-2020-05-24
Date: Tue, 19 May 2020 01:29:02 +0000
Message-ID: <86683.c630521449@nixpkgs.nixlore.dev>
In-Reply-To: <86683@nixpkgs.nixlore.dev>
References: <86683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86683#issuecomment-630521449
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now builds on Darwin, though I can't test it. The `xvfb_run` portability change is no longer required for that, as we can't run the integration tests anyway due to `gtk3` not supporting X11 by default on Darwin, so I can drop it if it's undesired.
