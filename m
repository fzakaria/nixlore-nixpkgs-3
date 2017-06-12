From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] generic-builder: Use buildInputs for haskell deps
Date: Mon, 12 Jun 2017 18:29:40 +0000
Message-ID: <26480.c307877632@nixpkgs.nixlore.dev>
In-Reply-To: <26480@nixpkgs.nixlore.dev>
References: <26480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26480#issuecomment-307877632
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Sorry about that. Very odd, as it looks like the issue is dependencies aren't being propagated, and I ran into that *and* fixed it when applying this diff locally. I'll take another look soon.
