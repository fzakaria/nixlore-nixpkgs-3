From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meson no longer able to pick up Boost
Date: Sat, 17 Oct 2020 17:22:02 +0000
Message-ID: <86131.c711051774@nixpkgs.nixlore.dev>
In-Reply-To: <86131@nixpkgs.nixlore.dev>
References: <86131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86131#issuecomment-711051774
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm guessing [mesonbuild/meson@08224da](https://github.com/mesonbuild/meson/commit/08224dafcba1b694fb624553e7d84deb565aae22) is the place to start looking.

We probably want to patch these bits out:

https://github.com/mesonbuild/meson/commit/08224dafcba1b694fb624553e7d84deb565aae22#diff-1b19eec47488c9254b2b24c85f61969816cae32b77a4fddd359c11ef97250c95R510-R519
