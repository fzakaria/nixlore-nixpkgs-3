From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg_4: drop
Date: Mon, 21 Dec 2026 15:44:54 +0000
Message-ID: <604795.c7917715421@nixpkgs.nixlore.dev>
In-Reply-To: <604795@nixpkgs.nixlore.dev>
References: <604795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604795#issuecomment-7917715421
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221154454.omkL5QISAkaLOVM6oD4pHRRfx3KabpAb16EEM5IDs0o@z>

> Let's rather wait for an upstream friction-graphics release

Sounds good to wait. Upstream did reply today and seems close to release.

Edit: my reasoning for just patching is that friction-graphics is a leaf unmaintained package that also currently fail to evaluate on darwin, others would just drop it instead.
