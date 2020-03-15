From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak SSL Certificate problem
Date: Sun, 15 Mar 2020 16:15:10 +0000
Message-ID: <82422.c599230828@nixpkgs.nixlore.dev>
In-Reply-To: <82422@nixpkgs.nixlore.dev>
References: <82422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82422#issuecomment-599230828
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell from other distros, p11-kit 0.23.20 should fix the issue which nixpkgs already has. Could it be related to how nss is packaged in nixpkgs? (As hinted by the Steam output, though I'm not sure if that error is new.)

An older bug but maybe related: https://github.com/p11-glue/p11-kit/issues/278
