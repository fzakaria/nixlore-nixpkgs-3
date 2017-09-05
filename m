From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam doesn't run ("libGL error: failed to load driver: swrast")
Date: Tue, 05 Sep 2017 23:11:43 +0000
Message-ID: <25957.c327328817@nixpkgs.nixlore.dev>
In-Reply-To: <25957@nixpkgs.nixlore.dev>
References: <25957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25957#issuecomment-327328817
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea whether this is a related issue, but might as well mention it, I guess. With the `newStdcpp = true;` workaround applied to get Steam to launch, this is what happens when I then try to launch Civ VI:

![Screenshot of Civ VI failing to launch](https://user-images.githubusercontent.com/399718/30087296-e0ac1060-926d-11e7-81c0-8a43c685cd39.png)

> An unrecoverable error has occurred, and Civilization VI cannot continue.
