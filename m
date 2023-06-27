From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localectl fails to find x11 keyboard definitions
Date: Tue, 27 Jun 2023 09:40:15 +0000
Message-ID: <19629.c1609146677@nixpkgs.nixlore.dev>
In-Reply-To: <19629@nixpkgs.nixlore.dev>
References: <19629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19629#issuecomment-1609146677
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that `services.xserver.exportConfiguration = true;` should be the default. This problem persists even in 2023.
