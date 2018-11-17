From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: add tag argument
Date: Sat, 17 Nov 2018 13:25:38 +0000
Message-ID: <50492.c439616828@nixpkgs.nixlore.dev>
In-Reply-To: <50492@nixpkgs.nixlore.dev>
References: <50492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50492#issuecomment-439616828
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not find any place where `fetchgit` is documented.

This will have no effect on `fetchFromGit{Hub,Lab}`; they require the `rev` attribute.
