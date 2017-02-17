From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build xmonad
Date: Fri, 17 Feb 2017 22:16:03 +0000
Message-ID: <22919.c280781619@nixpkgs.nixlore.dev>
In-Reply-To: <22919@nixpkgs.nixlore.dev>
References: <22919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22919#issuecomment-280781619
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could be a symptom that there are no plans that satisfy the version constraints declared by the `xmonad-extras` package. If that is the cause, the quick fix is to jailbreak the package.
