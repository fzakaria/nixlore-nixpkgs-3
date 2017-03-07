From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dogecoin: 1.8.2 -> 1.10.0
Date: Tue, 07 Mar 2017 10:54:15 +0000
Message-ID: <23582.c284688732@nixpkgs.nixlore.dev>
In-Reply-To: <23582@nixpkgs.nixlore.dev>
References: <23582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23582#issuecomment-284688732
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will look after work. Weird built and ran fine when I tested it

Sent from my iphone

On Mar 7, 2017, 4:53 AM -0600, Franz Pletz <notifications@github.com>, wrote:
>
> @fpletz commented on this pull request.
>
>
> In pkgs/applications/altcoins/dogecoin.nix (https://github.com/NixOS/nixpkgs/pull/23582#discussion_r104639377):
>
> > name = "dogecoin" + (toString (optional (!withGui) "d")) + "-" + version; version = "1.10.0"; src = fetchFromGitHub { owner = "dogecoin"; repo = "dogecoin"; rev = "v${version}"; - sha256 = "16q3rldj04hkzzjd23h0knszqr5dgixizy4iyc129mz8wa8pbnvy"; + sha256 = "16q3rldj04hkzzjd23h0knszqr5dgixizy4iyc129mz8wa8pbnvyt chec";
>
> error: hash ‘16q3rldj04hkzzjd23h0knszqr5dgixizy4iyc129mz8wa8pbnvyt chec’ has wrong length for hash type ‘sha256’
>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub (https://github.com/NixOS/nixpkgs/pull/23582#pullrequestreview-25483072), or mute the thread (https://github.com/notifications/unsubscribe-auth/AAHL7xMqqXpTZiH78VVKuc_YZhsYkdV4ks5rjTcNgaJpZM4MU-oD).
>
>
>
