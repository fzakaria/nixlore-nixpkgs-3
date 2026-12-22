From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig.fetchDeps: implement with lib.extendMkDerivation
Date: Tue, 22 Dec 2026 02:15:30 +0000
Message-ID: <605659.c7934111614@nixpkgs.nixlore.dev>
In-Reply-To: <605659@nixpkgs.nixlore.dev>
References: <605659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605659#issuecomment-7934111614
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built every usage of fetchDeps against this patch and they are all fine except blackshades which is broken before this patch (one of the dependencies is from a broken website).
