From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] masterpdfeditor: init at 4.2.70
Date: Wed, 02 Aug 2017 02:58:17 +0000
Message-ID: <27790.c319554138@nixpkgs.nixlore.dev>
In-Reply-To: <27790@nixpkgs.nixlore.dev>
References: <27790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27790#issuecomment-319554138
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the exact opposite experience to yours. My nix-build works for
masterpdfeditor4, but my nix-env doesn't properly install
masterpdfeditor, possibly due to the links I posted above something to
do with impurity in QT applications currently.

On 08/02/2017 02:41 AM, Frederik Rietdijk wrote:
>
> I meant the following doesn't work:
>
> |$(nix-build -A masterpdfeditor)/bin/masterpdfeditor4 |
>
> whereas
>
> |$ nix-env -iA masterpdfeditor -f . && masterpdfeditor4 |
>
> should.
>
> Note that running it from the store did work for me, but I suppose
> that's because I have a Plasma desktop with the same version of Qt.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/27790#issuecomment-319427050>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAnHHZ-mpNNPsLgMgIQcyV4aQUmmn89kks5sT1UcgaJpZM4On-Ey>.
>
