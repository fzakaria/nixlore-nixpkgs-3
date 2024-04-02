From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cursor is too tiny on HiDPI displays
Date: Tue, 02 Apr 2024 22:37:13 +0000
Message-ID: <34603.c2033220703@nixpkgs.nixlore.dev>
In-Reply-To: <34603@nixpkgs.nixlore.dev>
References: <34603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34603#issuecomment-2033220703
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The solution was to add services.xserver.upscaleDefaultCursor = true

Yes, most of the functionality behind `hardware.video.hidpi.enable` was split into different options, essentially because people disagreed on what hidpi means.
