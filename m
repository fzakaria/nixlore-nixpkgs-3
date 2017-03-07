From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dogecoin: 1.8.2 -> 1.10.0
Date: Tue, 07 Mar 2017 10:52:59 +0000
Message-ID: <23582.rc104639377@nixpkgs.nixlore.dev>
In-Reply-To: <23582.patch.06969cc023cd@nixpkgs.nixlore.dev>
References: <23582@nixpkgs.nixlore.dev> <23582.patch.06969cc023cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23582#discussion_r104639377
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/dogecoin.nix b/pkgs/applications/altcoins/dogecoin.nix
> @@ -6,15 +6,14 @@
> [...]
>    version = "1.10.0";
>  
>    src = fetchFromGitHub {
>      owner = "dogecoin";
>      repo = "dogecoin";
>      rev = "v${version}";
> -    sha256 = "16q3rldj04hkzzjd23h0knszqr5dgixizy4iyc129mz8wa8pbnvy";
> +    sha256 = "16q3rldj04hkzzjd23h0knszqr5dgixizy4iyc129mz8wa8pbnvyt chec";

```error: hash ‘16q3rldj04hkzzjd23h0knszqr5dgixizy4iyc129mz8wa8pbnvyt chec’ has wrong length for hash type ‘sha256’```
