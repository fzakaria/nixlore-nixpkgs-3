From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird U2F support doesn't work
Date: Tue, 12 May 2020 09:11:43 +0000
Message-ID: <87642.c627216396@nixpkgs.nixlore.dev>
In-Reply-To: <87642@nixpkgs.nixlore.dev>
References: <87642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87642#issuecomment-627216396
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the clear report. Just for sanity's sake; did you have

```
hardware.u2f.enable = true;
```
in your NixOS config? This is needed to load required udev and hwdb rules
