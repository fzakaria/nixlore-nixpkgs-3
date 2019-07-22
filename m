From: "madhukar93" <madhukar93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Global shortcuts triggering dbus commands are defunct in Plasma
Date: Mon, 22 Jul 2019 09:07:55 +0000
Message-ID: <38219.c513708037@nixpkgs.nixlore.dev>
In-Reply-To: <38219@nixpkgs.nixlore.dev>
References: <38219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38219#issuecomment-513708037
X-GitHub-Login: madhukar93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try installing the nixos package with attribute name qt5.full. Prior to installing that package I had the same issue. Afterwards, it worked.

Will try and write an update here

PS: @johnalotoski's solution worked. What's the solution here? To add the missing qt5 inputs to the `spectacle` package?
