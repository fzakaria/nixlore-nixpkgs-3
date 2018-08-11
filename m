From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] SAGA, SAGA LTS release, dependencies and QGIS SAGA plugin
Date: Sat, 11 Aug 2018 22:22:43 +0000
Message-ID: <39125.c412305163@nixpkgs.nixlore.dev>
In-Reply-To: <39125@nixpkgs.nixlore.dev>
References: <39125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39125#issuecomment-412305163
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39125&attempt_id=755a4bb2-2876-46ed-8781-d86a0b92f5df)

Attempted: libharu, libiodbc, vigra

The following builds were skipped because they don't evaluate on x86_64-darwin: saga, saga_2_3_2

Partial log (click to expand)
```
/nix/store/xmf3ag5ha7vcqqckqnrk7s0iw4mhb13f-libiodbc-3.52.12/lib/libiodbc.2.dylib: fixing dylib
/nix/store/xmf3ag5ha7vcqqckqnrk7s0iw4mhb13f-libiodbc-3.52.12/lib/libiodbcinst.2.dylib: fixing dylib
/nix/store/xmf3ag5ha7vcqqckqnrk7s0iw4mhb13f-libiodbc-3.52.12/lib/libiodbc.2.dylib: fixing dylib
/nix/store/xmf3ag5ha7vcqqckqnrk7s0iw4mhb13f-libiodbc-3.52.12/lib/libiodbcinst.2.dylib: fixing dylib
/nix/store/xmf3ag5ha7vcqqckqnrk7s0iw4mhb13f-libiodbc-3.52.12/lib/libiodbc.2.dylib: fixing dylib
/nix/store/xmf3ag5ha7vcqqckqnrk7s0iw4mhb13f-libiodbc-3.52.12/lib/libiodbcinst.2.dylib: fixing dylib
/nix/store/xmf3ag5ha7vcqqckqnrk7s0iw4mhb13f-libiodbc-3.52.12/lib/libiodbc.2.dylib: fixing dylib
/nix/store/xmf3ag5ha7vcqqckqnrk7s0iw4mhb13f-libiodbc-3.52.12/lib/libiodbcinst.2.dylib: fixing dylib
/nix/store/xmf3ag5ha7vcqqckqnrk7s0iw4mhb13f-libiodbc-3.52.12/lib/libiodbc.2.dylib: fixing dylib
/nix/store/xmf3ag5ha7vcqqckqnrk7s0iw4mhb13f-libiodbc-3.52.12/lib/libiodbcinst.2.dylib: fixing dylib
```
