From: "thomX75" <thomX75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_doublecmd:_fix_drive_mounting_by_using_store_pa?= =?utf-8?q?ths_for_libudev_and_li=E2=80=A6?=
Date: Tue, 29 Dec 2026 16:54:15 +0000
Message-ID: <608607.c8192984029@nixpkgs.nixlore.dev>
In-Reply-To: <608607@nixpkgs.nixlore.dev>
References: <608607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608607#issuecomment-8192984029
X-GitHub-Login: thomX75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229165415.UKo7wmHtpZWAu_nseTk44o6B_91LFpKGLLBvQE-A6SA@z>

Hi Gordon01,

No worries, I'm using module to have all this patches added so I can wait, however you asked for patch so sent it again for never version.
I guessing you mean nixpkgs on MacOS and unfortunately I'm not sure but I don't really think so.
MacOS would be dealing with all of this not nixpkgs on it.

Have great time.
Tom
--
Secured with Tuta Mail:
https://tuta.com/free-email

Dec 29, 2026, 16:08 by ***@***.***:

> Gordon01>  left a comment > (NixOS/nixpkgs#608607) <https://github.com/NixOS/nixpkgs/pull/608607#issuecomment-8191643995>
>
> Hello, > @thomX75 <https://github.com/thomX75>
>
>
> I'm on a little vacation and have limited time to work, hope you understand. Also I don't have access to linux PC since I shut it down when leaving :)
>
>
> Does this make sense on MacOS?
>
>
>
>
> —
> Reply to this email directly, > view it on GitHub <https://github.com/NixOS/nixpkgs/pull/608607?email_source=notifications_mention_author&email_token=BE74WMGV4WP47WLQUMC3EFD6APJGZBFGORXXA2LDOOJYFJLWMFWHKZNHGQ2TIMRXGE3KI5DZOBS2U4TFOBXXG2LUN5ZHTAVFOZQWY5LFVI3TGMZZHA3DGNRQGKSHI6LQMWSWS43TOVSYFJLWMFWHKZNKGYYTANBUGM4TSNZYUR2HS4DFVRYHK3DML5ZGK4LVMVZXJKTBOR2HE2LCOV2GK44YQKSXMYLMOVS2I5DSOVS2I3TBNVS3W5DIOJSWCZC7OBQXE5DJMNUXAYLOORPWCY3UNF3GS5DZQKSXMYLMOVS2I5DSOVS2I3TBNVS2453BORRWQX3BMN2GS5TJOR4YFJLWMFWHKZNMOB2WY3C7OJSXC5LFON2KI3TBNVS2W5DIOJSWCZC7OR4XAZMCUV3GC3DVMWTTIOJZGY4DGNFENZQW2ZNIMFRXI33SL5UWJAVFOZQWY5LFVE3TGMJXGMZTSMRTURXGC3LFVFUGC427NRQWEZLMQKSXMYLMOVS2SNZTG43DIMRSGYZKI3TBNVS2S2DBONPWYYLCMVWIFJLWMFWHKZNKGE4TKNJQGU4DANJUURXGC3LFVFUGC427NRQWEZLMQKSXMYLMOVS2WMJRGU2DIOJWGE4DOOFENZQW2ZNJNBQXGX3MMFRGK3FMON2WE2TFMN2F65DZOBS2YSLTON2WKQ3PNVWWK3TUU52HE2LHM5SXFJTDOJSWC5DF&notification_id=%2FNixOS%2Fnixpkgs%2Fpull%2F608607%23issuecomment-8191643995#issuecomment-8191643995>>  or > unsubscribe <https://github.com/notifications/unsubscribe-auth/BE74WMDUAXMXH6JFG2WOX236APJGZBFGORXXA2LDOOJYFJLWMFWHKZNHGQ2TIMRXGE3KI5DZOBS2U4TFOBXXG2LUN5ZHTAVFOZQWY5LFVI3TGMZZHA3DGNRQGKSHI6LQMWSWS43TOVSYFJLWMFWHKZNKGYYTANBUGM4TSNZYUR2HS4DFVRYHK3DML5ZGK4LVMVZXJKTBOR2HE2LCOV2GK44YQKSXMYLMOVS2I5DSOVS2I3TBNVS3W5DIOJSWCZC7OBQXE5DJMNUXAYLOORPWCY3UNF3GS5DZQKSXMYLMOVS2I5DSOVS2I3TBNVS2453BORRWQX3BMN2GS5TJOR4YFJLWMFWHKZNMOB2WY3C7OJSXC5LFON2KI3TBNVS2W5DIOJSWCZC7OR4XAZMCUV3GC3DVMWTTIOJZGY4DGNFENZQW2ZNIMFRXI33SL5UWJAVFOZQWY5LFVE3TGMJXGMZTSMRTURXGC3LFVFUGC427NRQWEZLMQKSXMYLMOVS2SNZTG43DIMRSGYZKI3TBNVS2S2DBONPWYYLCMVWIFJLWMFWHKZNKGE4TKNJQGU4DANJUURXGC3LFVFUGC427NRQWEZLMQKSXMYLMOVS2WMJRGU2DIOJWGE4DOOFENZQW2ZNJNBQXGX3MMFRGK3FMON2WE2TFMN2F65DZOBS2YSLTON2WKQ3PNVWWK3TUU52HE2LHM5SXFJTDOJSWC5DF>> .
> You are receiving this email because you were mentioned.
>
>
>
>
> Triage notifications on the go with GitHub Mobile for > iOS <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>>  or > Android <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>> .
>
>
>                                                            
>
