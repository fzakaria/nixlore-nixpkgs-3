From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt "clear linux" patches?
Date: Sun, 29 Oct 2023 21:02:16 +0000
Message-ID: <63708.c1784224079@nixpkgs.nixlore.dev>
In-Reply-To: <63708@nixpkgs.nixlore.dev>
References: <63708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63708#issuecomment-1784224079
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShalokShalom we don't need entire new repos or infrastructure, we already have all of that. The real meat of this is getting individual patches and tweaks into individual packages. With Nix we can hide all of them by default behind a opt-in override flag anyways (or perhaps even a `config` attribute).
