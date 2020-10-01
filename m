From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: build NixOS/Nixpkgs manuals
Date: Thu, 01 Oct 2020 23:48:33 +0000
Message-ID: <88488.c702453684@nixpkgs.nixlore.dev>
In-Reply-To: <88488@nixpkgs.nixlore.dev>
References: <88488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88488#issuecomment-702453684
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @zimbatm.

I've split this into two separate actions so that the entire job is conditional on its path being modified.
