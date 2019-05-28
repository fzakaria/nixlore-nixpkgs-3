From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] compton: 0.1_beta2.5 -> 6.2
Date: Tue, 28 May 2019 20:35:41 +0000
Message-ID: <61681.c496679155@nixpkgs.nixlore.dev>
In-Reply-To: <61681@nixpkgs.nixlore.dev>
References: <61681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61681#issuecomment-496679155
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Effectively breaks some configs since compton doesn't seem to take well of duplicate settings (`wintypes`).
