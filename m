From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aria2-next: init at 3.1.5
Date: Sun, 13 Dec 2026 15:19:25 +0000
Message-ID: <548401.rc4904767984@nixpkgs.nixlore.dev>
In-Reply-To: <548401.rc4563572413@nixpkgs.nixlore.dev>
References: <548401@nixpkgs.nixlore.dev> <548401.rc4563572413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548401#discussion_r4904767984
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213151925.9W0EwjIbTf-8p2Ss5LKDrHwKDga4QWcdzX7NuN4jcbk@z>

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -294,6 +294,7 @@ in
>    appliance-repart-image = runTest ./appliance-repart-image.nix;
>    appliance-repart-image-verity-store = runTest ./appliance-repart-image-verity-store.nix;
>    aria2 = runTest ./aria2.nix;
> +  aria2-next = runTest ./aria2-next.nix;

I added test cases for aria2-next — they're now in the same file as aria2.
