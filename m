From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot optain certificates for new domains on Let's encrypt. (ACMEv2 required)
Date: Sat, 02 Nov 2019 12:58:31 +0000
Message-ID: <72571.c549041464@nixpkgs.nixlore.dev>
In-Reply-To: <72571@nixpkgs.nixlore.dev>
References: <72571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72571#issuecomment-549041464
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay … after `nix-channel --update` it works. It seems the update from simp_le 0.9.0 to 0.16.0 that has been commited on 2019-10-17 fixes the problem.
