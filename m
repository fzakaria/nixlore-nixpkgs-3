From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: remove scp support via libssh2
Date: Mon, 28 Dec 2026 16:54:17 +0000
Message-ID: <608572.r6533557169@nixpkgs.nixlore.dev>
In-Reply-To: <608572@nixpkgs.nixlore.dev>
References: <608572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608572#pullrequestreview-6533557169
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'd prefer just swiching the default to `false` and leaving the option available for now so that we can override back to what we had before relatively easily in packages that do end up relying on scp from curl
