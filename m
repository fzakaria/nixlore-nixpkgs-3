From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: machinectl does not work
Date: Thu, 30 Apr 2020 15:29:58 +0000
Message-ID: <12347.c621927626@nixpkgs.nixlore.dev>
In-Reply-To: <12347@nixpkgs.nixlore.dev>
References: <12347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12347#issuecomment-621927626
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed since https://github.com/NixOS/nixpkgs/pull/70352 - `nixosTests.systemd-importd` also contains a test verifying this. Please comment if it doesn't.
