From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Theme is broken on several tabs of systemsettings5
Date: Mon, 12 Oct 2020 04:19:02 +0000
Message-ID: <79713.c706849082@nixpkgs.nixlore.dev>
In-Reply-To: <79713@nixpkgs.nixlore.dev>
References: <79713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79713#issuecomment-706849082
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How are we supposed to get the fix? For me (on `nixos-unstable`), it still looks like the widgets in the original post:
![image](https://user-images.githubusercontent.com/26806/95704821-040ce800-0c4a-11eb-9d24-b14571367f8b.png)

With a manually-specified `QT_QUICK_CONTROLS_STYLE=Plasma` it applies a native widget look, but it's broken in a different way (see "Orientation"):
![image](https://user-images.githubusercontent.com/26806/95704861-26066a80-0c4a-11eb-92fd-5f303002e011.png)

Am I missing something, or can we reopen this issue?
