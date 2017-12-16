From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-update-activation-environment is broken
Date: Sat, 16 Dec 2017 08:58:28 +0000
Message-ID: <17943.c352170819@nixpkgs.nixlore.dev>
In-Reply-To: <17943@nixpkgs.nixlore.dev>
References: <17943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17943#issuecomment-352170819
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think it should work pretty well for globally installed packages but for user installed packages I think the situation is still as I outlined above. Unfortunately I haven't had time to work on it.

Since I install packages mostly in my user profile I would prefer not to switch to socket activation by default until the issues are fixed.
