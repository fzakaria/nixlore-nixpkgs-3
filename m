From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_attribute_=E2=80=98gtk3=5F16=E2=80=99_missing,_at_"/etc/nix?= =?utf-8?q?os/configuration.nix"?=
Date: Fri, 12 Jun 2015 15:52:47 +0000
Message-ID: <8311.c111533695@nixpkgs.nixlore.dev>
In-Reply-To: <8311@nixpkgs.nixlore.dev>
References: <8311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8311#issuecomment-111533695
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove those overrides in your config, `gtk3_16` is now `gtk`, and `gnome3_16` is the default `gnome`.
