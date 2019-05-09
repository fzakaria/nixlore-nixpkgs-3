From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ckb-next service: apply udev rules provided by package
Date: Thu, 09 May 2019 21:43:10 +0000
Message-ID: <60263.c491079532@nixpkgs.nixlore.dev>
In-Reply-To: <60263@nixpkgs.nixlore.dev>
References: <60263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60263#issuecomment-491079532
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested that this compiles and boots without error, and successfully detects my Corsair keyboard (Strafe) and mouse (Sabre RGB).

Additionally I can confirm that symlinks in `/dev/input/by-id` were created by the inclusion of this udev rule, which do not exist without this change having been made.

This is now ready for review.
