From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchcargo: use flat tar.gz file for vendored src instead of recursive hash dir
Date: Wed, 29 Jan 2020 05:04:36 +0000
Message-ID: <78501.c579594205@nixpkgs.nixlore.dev>
In-Reply-To: <78501@nixpkgs.nixlore.dev>
References: <78501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78501#issuecomment-579594205
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, I'll play around with the idea of creating an entirely different `fetchcargo` helper and leaving the old one modified and see how it looks.  Either way I intend to get us back to just having 1 standard way of doing things and hope to delete the legacy behavior once ported, but tactically your suggestion might be superior.
