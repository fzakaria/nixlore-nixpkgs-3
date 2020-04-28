From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium doesn't see WideVine component needed by Netflix, even if enabled
Date: Tue, 28 Apr 2020 02:26:24 +0000
Message-ID: <8479.c620338989@nixpkgs.nixlore.dev>
In-Reply-To: <8479@nixpkgs.nixlore.dev>
References: <8479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8479#issuecomment-620338989
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an isssue today:

```
Nixos version: 19.09.2470.4a0df0ce263 (Loris)
Chromium version: 81.0.4044.122 (Developer Build) (64-bit)
```

chrome://components/

gives
```
Widevine Content Decryption Module - Version: 0.0.0.0
Status - Up-to-date
```

https://github.com/NixOS/nixpkgs/issues/82469
