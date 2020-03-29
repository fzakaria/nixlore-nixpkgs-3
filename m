From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgedit: init at 0.10.0
Date: Sun, 29 Mar 2020 10:58:04 +0000
Message-ID: <83597.c605618386@nixpkgs.nixlore.dev>
In-Reply-To: <83597@nixpkgs.nixlore.dev>
References: <83597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83597#issuecomment-605618386
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, as far as I can see, this is built withg qt4. I still get the following error:

```
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```

And a segfault afterwards. But I am not sure whether this is due that I run wayland and sway and whether it would work on x11...
