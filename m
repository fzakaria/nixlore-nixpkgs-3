From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update the flatpak-builder package for YAML support
Date: Mon, 16 Jul 2018 10:31:00 +0000
Message-ID: <43595.c405206640@nixpkgs.nixlore.dev>
In-Reply-To: <43595@nixpkgs.nixlore.dev>
References: <43595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43595#issuecomment-405206640
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just adding `libyaml` to the expression’s `buildInputs` should fix that.
