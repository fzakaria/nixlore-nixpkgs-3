From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/knot: add keyFiles option
Date: Sat, 08 Feb 2020 10:26:27 +0000
Message-ID: <79266.c583723806@nixpkgs.nixlore.dev>
In-Reply-To: <79266@nixpkgs.nixlore.dev>
References: <79266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79266#issuecomment-583723806
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of adding an option to disable configuration checks I added a `keyFiles` option that implicitly disable configuration checks when used. This also gets permissions right in combination with knot's DynamicUser option.
