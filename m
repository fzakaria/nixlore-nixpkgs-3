From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Thu, 18 Jun 2026 12:29:36 +0000
Message-ID: <487497.r4524838096@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#pullrequestreview-4524838096
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260618122936.0BSbxP3b9K9uhSdrsgQ1gHbJ6-HrMUhSonCa--f6sb4@z>

How does this interact with the LD_LIBRARY_PATH shenanigans we do here: https://github.com/SaltedFishesNG/nixpkgs/blob/ff98b92150998c2ade6dc7a97d86852594a6967c/pkgs/os-specific/linux/systemd/default.nix#L860 


Can this be cleaned up now?
