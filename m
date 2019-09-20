From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/containers: add unprivileged option
Date: Fri, 20 Sep 2019 09:08:52 +0000
Message-ID: <67336.c533474401@nixpkgs.nixlore.dev>
In-Reply-To: <67336@nixpkgs.nixlore.dev>
References: <67336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67336#issuecomment-533474401
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it help to disable `DynamicUser` on `nscd`? We recently added that and we could revert that again.   Why this is not working is above me though. Franz and I will ask around with the systemd guys this weekend as we're meeting up with them.
