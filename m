From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightlocker: broken on second lock activation with systemd 243
Date: Tue, 22 Oct 2019 12:14:11 +0000
Message-ID: <69399.c544932777@nixpkgs.nixlore.dev>
In-Reply-To: <69399@nixpkgs.nixlore.dev>
References: <69399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69399#issuecomment-544932777
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dmvianna I've updated systemd on staging-19.09 to include those fixes https://github.com/NixOS/nixpkgs/pull/71616 and in staging https://github.com/NixOS/nixpkgs/pull/71615. So yes, eventually it will be in 19.09.

Closing this as fixed.
