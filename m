From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/almir: option for url prefix & minor changes
Date: Sat, 03 Jan 2015 20:15:55 +0000
Message-ID: <5554.c68607933@nixpkgs.nixlore.dev>
In-Reply-To: <5554@nixpkgs.nixlore.dev>
References: <5554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5554#issuecomment-68607933
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also here you have to change pythonpath and add pastedeploy, while this could be solved by appending to systemd options, besides being ugly, it has high risk of breaking and is again bad practice.
