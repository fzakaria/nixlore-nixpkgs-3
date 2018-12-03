From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyflame: init at 1.6.7
Date: Mon, 03 Dec 2018 19:59:15 +0000
Message-ID: <51385.c443849178@nixpkgs.nixlore.dev>
In-Reply-To: <51385@nixpkgs.nixlore.dev>
References: <51385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51385#issuecomment-443849178
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently build failures on aarch64 are known: https://github.com/uber/pyflame/issues/136
I'll restrict meta.platform.
