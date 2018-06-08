From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Implement standardized "use flags" for Nixpkgs
Date: Fri, 08 Jun 2018 14:04:27 +0000
Message-ID: <39580.c395771005@nixpkgs.nixlore.dev>
In-Reply-To: <39580@nixpkgs.nixlore.dev>
References: <39580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580#issuecomment-395771005
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also forgot to mention. I'd love `headlessLinux` to be `nographicsLinux // nosoundLinux` or similar. I find those things to be useful by themselves too, e.g. a X11-less singe board computer (RPi, BBB) that has ALSA enabled and is connected to a USB sound card and a speaker set to make a standalone music player/announcement system/personal assistant (when connected to a mic).
