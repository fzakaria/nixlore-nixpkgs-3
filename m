From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: fix handling of cfg.additionalCapabilities
Date: Mon, 25 Nov 2019 09:50:16 +0000
Message-ID: <72996.c558076331@nixpkgs.nixlore.dev>
In-Reply-To: <72996@nixpkgs.nixlore.dev>
References: <72996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72996#issuecomment-558076331
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elohmeier could you extend one of the `nixos/tests/containers-*` test to exercise `additionalCapabilities` and check for it, so we can assure this doesn't break in the future?
