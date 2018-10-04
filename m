From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild test (and switch) causes pam_mount to remount
Date: Thu, 04 Oct 2018 04:19:59 +0000
Message-ID: <44586.c426880360@nixpkgs.nixlore.dev>
In-Reply-To: <44586@nixpkgs.nixlore.dev>
References: <44586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44586#issuecomment-426880360
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't actually a duplicate. With the fix in #47842, ```nixos-rebuild switch``` still prompts once (versus twice before) so must be another ```system.activationScript``` that causes this. This isn't critical though, just annoying.
