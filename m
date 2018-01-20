From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Rust platform improvements
Date: Sat, 20 Jan 2018 21:17:55 +0000
Message-ID: <34034.c359202819@nixpkgs.nixlore.dev>
In-Reply-To: <34034@nixpkgs.nixlore.dev>
References: <34034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34034#issuecomment-359202819
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally yes @bachp but it's more difficult to implement because it requires more coordination between nix and cargo. Nix has to download the files and place them where cargo expects them.
