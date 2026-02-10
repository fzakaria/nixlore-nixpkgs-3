From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Tue, 10 Feb 2026 15:30:38 +0000
Message-ID: <487497.c3878556658@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#issuecomment-3878556658
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260210153038.cDtaNVrOXP2gcI94HWkCxDK7ZoIUCD4uVktfGvU2mjA@z>

> systemd-cryptsetup doesn’t have a --token-only mode and will always prompt for a passphrase, so it simply can’t handle this scenario.

Is there an upstream bug about this, or is a result of some of our packaging? This sounds like a serious limitation.
