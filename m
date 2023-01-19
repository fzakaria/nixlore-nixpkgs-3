From: "fabrizioschiano" <fabrizioschiano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel i915: *ERROR* failed to enable link training
Date: Thu, 19 Jan 2023 19:43:34 +0000
Message-ID: <36392.c1397509243@nixpkgs.nixlore.dev>
In-Reply-To: <36392@nixpkgs.nixlore.dev>
References: <36392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36392#issuecomment-1397509243
X-GitHub-Login: fabrizioschiano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here.

```bash
OS: Ubuntu 22.04
Kernel: 5.15.0-58-generic
Nvidia driver: 520.61.05
```

I noticed that this happens (supposedly) more often when I suspend the laptop and it is connected to a docking station and suspended. Then, on wake up I got this problem.
