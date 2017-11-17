From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to start Network Time Synchronization.
Date: Fri, 17 Nov 2017 05:08:35 +0000
Message-ID: <31540.c345146878@nixpkgs.nixlore.dev>
In-Reply-To: <31540@nixpkgs.nixlore.dev>
References: <31540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31540#issuecomment-345146878
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, systemd fails to setup a Linux user namespace for its service, and it does not tell you why. May you request better diagnostics from systemd developers? Also consider these possible causes: https://github.com/mholt/caddy/issues/1104#issuecomment-259100484; I'll look into this issue if you tell that disabling those features for systemd-timesyncd does not help.
