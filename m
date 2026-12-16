From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrefly: 1.4.1 -> 1.5.2
Date: Wed, 16 Dec 2026 06:13:01 +0000
Message-ID: <595980.c7761210646@nixpkgs.nixlore.dev>
In-Reply-To: <595980@nixpkgs.nixlore.dev>
References: <595980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595980#issuecomment-7761210646
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would a debug build help? Wouldnt a debug build use more memory since it’s
not optimized?

> Also, new version is out again 😅

I can’t keep up lol.

On Tue, Dec 15, 2026 at 7:40 AM Sheikh ***@***.***> wrote:

> *cybardev* left a comment (NixOS/nixpkgs#595980)
> <https://github.com/NixOS/nixpkgs/pull/595980#issuecomment-7740496088>
>
> upstream checked it and believed it to be an OOM issue. can we use debug
> profile for checkPhase only, while keeping release profile for buildPhase?
>
> Also, new version is out again 😅
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/595980#issuecomment-7740496088> or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/A3QHV6I2GDNOULM6Z7QY3YL56FLN3BFGORXXA2LDOOJYFJLWMFWHKZNHGQ2TIMRXGE3KI5DZOBS2U4TFOBXXG2LUN5ZHTAVFOZQWY5LFVI3DOMJUGQ2TMOBTGCSHI6LQMWSWS43TOVSYFJLWMFWHKZNKGU2TQMBWG44TIMRQUR2HS4DFVRYHK3DML5ZGK4LVMVZXJKTBOR2HE2LCOV2GK44ZQKSXMYLMOVS2I5DSOVS2I3TBNVS3W5DIOJSWCZC7OBQXE5DJMNUXAYLOORPWCY3UNF3GS5DZQKSXMYLMOVS2I5DSOVS2I3TBNVS2453BORRWQX3BMN2GS5TJOR4YFJLWMFWHKZNMOB2WY3C7OJSXC5LFON2KI3TBNVS2W5DIOJSWCZC7OR4XAZMCUV3GC3DVMWUDKMBRGM2DEMZZURXGC3LFVBQWG5DPOJPWSZECUV3GC3DVMWUTEOJQGEZDEOBRHGSG4YLNMWUWQYLTL5WGCYTFNSBKK5TBNR2WLKJXGMYTOMZTHEZDHJDOMFWWLKLIMFZV63DBMJSWZAVFOZQWY5LFVE3TGMJXGM2TEMRSURXGC3LFVFUGC427NRQWEZLMQKSXMYLMOVS2SNZUGA3TCNBZGE2KI3TBNVS2S2DBONPWYYLCMVWIFJLWMFWHKZNLGEYTKNBUHE3DCOBXHCSG4YLNMWUWQYLTL5WGCYTFNSWHG5LCNJSWG5C7OR4XAZNMJFZXG5LFINXW23LFNZ2KO5DSNFTWOZLSUZRXEZLBORSQ>
> .
> You are receiving this email because you were mentioned.
>
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>
> .
>
>
