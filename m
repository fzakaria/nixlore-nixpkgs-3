From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oterm: fix race when generating shell completions
Date: Mon, 28 Dec 2026 11:24:12 +0000
Message-ID: <608250.c8148636699@nixpkgs.nixlore.dev>
In-Reply-To: <608250@nixpkgs.nixlore.dev>
References: <608250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608250#issuecomment-8148636699
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin fails because `geos` is broken there (#607735), not because of this change. I'll retest `oterm` on darwin once `geos` builds again
