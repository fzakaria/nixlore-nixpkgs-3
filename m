From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unclutter-xfixes does not work on boot
Date: Tue, 14 Mar 2017 14:58:52 +0000
Message-ID: <23491.c286447788@nixpkgs.nixlore.dev>
In-Reply-To: <23491@nixpkgs.nixlore.dev>
References: <23491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23491#issuecomment-286447788
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this works. I guess it's important to have the `.service` at the end of the `touch`.
