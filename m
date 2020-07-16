From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 84: fontconfig-2.10.2: 1 advisory
Date: Thu, 16 Jul 2020 10:39:23 +0000
Message-ID: <88289.c659328172@nixpkgs.nixlore.dev>
In-Reply-To: <88289@nixpkgs.nixlore.dev>
References: <88289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88289#issuecomment-659328172
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We only use config files. We could probably just delete everything but `/etc` from the derivation, or remove it from top-level.
