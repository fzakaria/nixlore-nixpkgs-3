From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update python-cryptography to 1.0.
Date: Sun, 16 Aug 2015 11:16:14 +0000
Message-ID: <9274.c131526524@nixpkgs.nixlore.dev>
In-Reply-To: <9274@nixpkgs.nixlore.dev>
References: <9274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9274#issuecomment-131526524
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this build ? I get errors about missing `ipaddress` and `enum34`. Said errors vanish after adding this packages in the `buildInputs` of `cryptography`.
