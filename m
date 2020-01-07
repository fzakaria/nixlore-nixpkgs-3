From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plan9port:
Date: Tue, 07 Jan 2020 18:40:28 +0000
Message-ID: <77228.c571716206@nixpkgs.nixlore.dev>
In-Reply-To: <77228@nixpkgs.nixlore.dev>
References: <77228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77228#issuecomment-571716206
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That rings a bell, I think it's because some of the plan9port programs conflict with the GNU programs (in names, with incompatible flags), so this is how we 'namespace' it. Should document it though!
