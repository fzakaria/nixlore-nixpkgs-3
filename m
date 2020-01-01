From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Telegraf extraConfig is not recursively merged
Date: Wed, 01 Jan 2020 01:05:32 +0000
Message-ID: <32217.c570011475@nixpkgs.nixlore.dev>
In-Reply-To: <32217@nixpkgs.nixlore.dev>
References: <32217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32217#issuecomment-570011475
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What would break if we simply change `types.attrs` to use `lib.recursiveUpdate`? I believe that should just work and fix this issue?
