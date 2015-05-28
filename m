From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: refactor
Date: Thu, 28 May 2015 13:40:49 +0000
Message-ID: <8039.c106314603@nixpkgs.nixlore.dev>
In-Reply-To: <8039@nixpkgs.nixlore.dev>
References: <8039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8039#issuecomment-106314603
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be perfectly honest, I don't see much of an advantage to the re-factored expression. The split between `buildInputs` and `nativeBuildInputs` is useful for sure, but the rest are just stylistic changes that don't accomplish much, IMHO.

Did I miss anything?
