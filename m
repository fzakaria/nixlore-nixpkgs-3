From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update android sdk, add license config option and selectable build tools
Date: Thu, 01 Nov 2018 11:37:09 +0000
Message-ID: <48848.c435014271@nixpkgs.nixlore.dev>
In-Reply-To: <48848@nixpkgs.nixlore.dev>
References: <48848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48848#issuecomment-435014271
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right. Did not pay enough attention. `autoPatchelfHook` might be a better fix since it will automatically detect missing libraries at build time.
