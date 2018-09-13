From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Sickbeard/Sickgear/Sickrage: Init and module
Date: Thu, 13 Sep 2018 17:50:24 +0000
Message-ID: <46607.c421094321@nixpkgs.nixlore.dev>
In-Reply-To: <46607@nixpkgs.nixlore.dev>
References: <46607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46607#issuecomment-421094321
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I don't understand why we don't leverage Systemd's [`dynamicUser`](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#DynamicUser=) and all relative options (`RuntimeDirectory`, `StateDirectory`, etc…).

@sterfield Interesting. Does sickbeard not store download files under the directory specified? How would that work with DynamicUser?

I have transmission running on my system and since there is a dedicated user I can add the transmission group to my own user accounts extra groups so I have access to the downloaded files.
