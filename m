From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repeating bootup and shutdown errors in journald
Date: Thu, 17 Jul 2014 02:00:17 +0000
Message-ID: <3280.c49250739@nixpkgs.nixlore.dev>
In-Reply-To: <3280@nixpkgs.nixlore.dev>
References: <3280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3280#issuecomment-49250739
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lennart told me that the logind error is because dbus was terminated first then logind, and it could be that it might need to be the other way around, logind terminate then dbus terminate.
