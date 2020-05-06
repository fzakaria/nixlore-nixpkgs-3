From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscordctl: init at 1.7.0
Date: Wed, 06 May 2020 19:06:37 +0000
Message-ID: <86943.c624833901@nixpkgs.nixlore.dev>
In-Reply-To: <86943@nixpkgs.nixlore.dev>
References: <86943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86943#issuecomment-624833901
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not, it allows you to select which branch to use with the `branch` variable (default is stable).
That sets the `discord` variable to the version of Discord selected, which gets used in the `patchPhase`.
