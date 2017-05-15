From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit no longer complains when rev/hash don't match
Date: Mon, 15 May 2017 06:47:48 +0000
Message-ID: <25755.c301390331@nixpkgs.nixlore.dev>
In-Reply-To: <25755@nixpkgs.nixlore.dev>
References: <25755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25755#issuecomment-301390331
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchgit` used to re-fetch the source when the revision changed even if the hash remained the same --- and then it would notice and complain about that mismatch. Now it no longer does. This change in behavior does not feel like am improvement. 😞
