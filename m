From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: 1.4.7 -> 1.4.9
Date: Mon, 23 Sep 2019 02:33:49 +0000
Message-ID: <69067.c533944029@nixpkgs.nixlore.dev>
In-Reply-To: <69067@nixpkgs.nixlore.dev>
References: <69067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69067#issuecomment-533944029
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bbigras: IIUC, the ICU extension is only needed if you want to search case-insensitively, but since we didn't have it so far, I think nobody will be hurt if it still isn't supported.
