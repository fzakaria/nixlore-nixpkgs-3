From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: disable harfbust shape test on CoreText
Date: Wed, 30 Dec 2026 19:50:38 +0000
Message-ID: <609544.c8232746135@nixpkgs.nixlore.dev>
In-Reply-To: <609544@nixpkgs.nixlore.dev>
References: <609544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609544#issuecomment-8232746135
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed just the CoreText shaper from the test now, instead of disabling the test altogether
