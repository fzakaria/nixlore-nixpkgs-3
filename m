From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] module system: small eval optimization
Date: Sat, 26 Jan 2019 20:07:37 +0000
Message-ID: <54637.c457861938@nixpkgs.nixlore.dev>
In-Reply-To: <54637@nixpkgs.nixlore.dev>
References: <54637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54637#issuecomment-457861938
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh nice! I didn't know the `options` attribute of `mkOption` could be fully replaced by just setting the type. This might enable me to finish my small experiment of having a proper NixOps module, bringing lots of cool stuff.
