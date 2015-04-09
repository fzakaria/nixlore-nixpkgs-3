From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] percol: 0.0.8 -> 0.1.0 (now supports python 3)
Date: Thu, 09 Apr 2015 09:11:11 +0000
Message-ID: <7029.c91168417@nixpkgs.nixlore.dev>
In-Reply-To: <7029@nixpkgs.nixlore.dev>
References: <7029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7029#issuecomment-91168417
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

percol-0.1.0 depends on cmigemo library, which build chain requires significant changes to be nix-compatible (I mean purely deterministic).
Closing this PR as I don't have the time/motivation to handle that right now.
