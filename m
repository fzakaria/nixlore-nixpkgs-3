From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl: 1.1.0 -> 1.1.1
Date: Tue, 11 Sep 2018 14:53:30 +0000
Message-ID: <46524.c420302866@nixpkgs.nixlore.dev>
In-Reply-To: <46524@nixpkgs.nixlore.dev>
References: <46524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46524#issuecomment-420302866
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I just  noticed that you actually did remove the `1_1_0` version, I missed that at first.

The commit message is a bit confusing though. You don't actually update openssl,  you just update the dependency for a few versions right? Or am I misreading that?
