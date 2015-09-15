From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot connect with updated wpa_supplicant
Date: Tue, 15 Sep 2015 18:05:49 +0000
Message-ID: <8332.c140485649@nixpkgs.nixlore.dev>
In-Reply-To: <8332@nixpkgs.nixlore.dev>
References: <8332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8332#issuecomment-140485649
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I see the workaround was reverted, so what do we do about this to satisfy both cases? (Some want TLS-1.2 and some want eduroam.) Make it configurable? I can't see anyone having a version that can do both (e.g. Debian and Arch still use 2.3).
