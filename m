From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clprover: init at 1.0.3
Date: Tue, 26 Feb 2019 11:22:50 +0000
Message-ID: <56403.c467401353@nixpkgs.nixlore.dev>
In-Reply-To: <56403@nixpkgs.nixlore.dev>
References: <56403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56403#issuecomment-467401353
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please set `meta.platforms`? Apparently upstream doesn't care outside of `x86_64-linux`, which is OK but probably worth recording.
