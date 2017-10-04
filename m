From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitlab service does not work in NixOS 17.09
Date: Wed, 04 Oct 2017 07:09:02 +0000
Message-ID: <30059.c334068356@nixpkgs.nixlore.dev>
In-Reply-To: <30059@nixpkgs.nixlore.dev>
References: <30059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30059#issuecomment-334068356
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

or add `services.nixosManual.enable = true;` in the config.
