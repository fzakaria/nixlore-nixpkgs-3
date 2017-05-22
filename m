From: "lambdax-x" <lambdax-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: silent microphone
Date: Mon, 22 May 2017 19:34:39 +0000
Message-ID: <25993.c303198312@nixpkgs.nixlore.dev>
In-Reply-To: <25993@nixpkgs.nixlore.dev>
References: <25993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25993#issuecomment-303198312
X-GitHub-Login: lambdax-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think I need to:
```bash
Simple mixer control 'Capture',0
  Capabilities: cvolume cswitch
  Capture channels: Front Left - Front Right
  Limits: Capture 0 - 80
  Front Left: Capture 80 [100%] [6.00dB] [on]   # <-- is on
  Front Right: Capture 80 [100%] [6.00dB] [on]  # <-- also
```
