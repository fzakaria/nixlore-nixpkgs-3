From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix id mismatches
Date: Sat, 07 Nov 2015 10:06:48 +0000
Message-ID: <6722.c154688380@nixpkgs.nixlore.dev>
In-Reply-To: <6722@nixpkgs.nixlore.dev>
References: <6722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6722#issuecomment-154688380
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a warning, not an error. You can modify uid yourself, but you'll also have to change permissions on your filesystem.
