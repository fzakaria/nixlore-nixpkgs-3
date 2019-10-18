From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome session randomly crashes on unlock
Date: Fri, 18 Oct 2019 13:00:47 +0000
Message-ID: <71305.c543731475@nixpkgs.nixlore.dev>
In-Reply-To: <71305@nixpkgs.nixlore.dev>
References: <71305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71305#issuecomment-543731475
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like `(self: super: { pasystray = super.enableDebugging super.pasystray; })`
