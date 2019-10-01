From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightlocker: broken on second lock activation with systemd 243
Date: Tue, 01 Oct 2019 13:57:49 +0000
Message-ID: <69399.c537048910@nixpkgs.nixlore.dev>
In-Reply-To: <69399@nixpkgs.nixlore.dev>
References: <69399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69399#issuecomment-537048910
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not go into this branch the second time: https://github.com/the-cavalry/light-locker/blob/7587b53954a4d1c41a76d178d5e11ebb59eba922/src/gs-manager.c#L533
