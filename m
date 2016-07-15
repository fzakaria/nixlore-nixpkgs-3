From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirrors: add downloads.sourceforge.net
Date: Fri, 15 Jul 2016 09:56:52 +0000
Message-ID: <16976.c232910563@nixpkgs.nixlore.dev>
In-Reply-To: <16976@nixpkgs.nixlore.dev>
References: <16976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16976#issuecomment-232910563
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SF mirrors I've tried seem to serve downloads over HTTP. I believe the consensus is that HTTPS for source downloads isn't that important (we rely primarily on checksums for authentication).
