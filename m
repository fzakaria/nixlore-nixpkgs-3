From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: 0.3.8 -> 0.3.9
Date: Sat, 07 Nov 2015 17:38:18 +0000
Message-ID: <10786.c154728728@nixpkgs.nixlore.dev>
In-Reply-To: <10786@nixpkgs.nixlore.dev>
References: <10786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10786#issuecomment-154728728
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah you have to reverse the logic. So `disabled = isGo14;`
