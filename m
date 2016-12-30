From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS VMs: `boot.tmpOnTmpfs` tmpfs masks 9P mount-points
Date: Fri, 30 Dec 2016 00:24:11 +0000
Message-ID: <21490.c269714434@nixpkgs.nixlore.dev>
In-Reply-To: <21490@nixpkgs.nixlore.dev>
References: <21490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21490#issuecomment-269714434
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, the file modes are the same as on the host, which makes sense, but raises the question of why I could access them as non-root before.
