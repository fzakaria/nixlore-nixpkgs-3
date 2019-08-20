From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] [19.03] gitlab updates
Date: Tue, 20 Aug 2019 23:36:09 +0000
Message-ID: <66622.c523235650@nixpkgs.nixlore.dev>
In-Reply-To: <66622@nixpkgs.nixlore.dev>
References: <66622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66622#issuecomment-523235650
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this a close look - the removal of the `create_hooks` command happened inside 783c2f61066ff25718df39f4b5d4ef1193ed86d9.

I managed to spot some other missed commits, the nixos module on master and in this PR are now in sync (except 3f4a353737f165d4935c0404404c0de6eea92093 not applied).
