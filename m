From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: update to v3.14.10
Date: Wed, 05 Nov 2014 00:41:21 +0000
Message-ID: <4693.c61741748@nixpkgs.nixlore.dev>
In-Reply-To: <4693@nixpkgs.nixlore.dev>
References: <4693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4693#issuecomment-61741748
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @flosse Is the problem with 3.14.4 just that it didn't have support for your printer yet? 

I have no idea. Its a Laser Jet Pro 400 451dw.

> Or was you printer supported by that release and it just didn't work in NixOS?

Yes it doesn't work :( Neither with 3.14.4 nor with 3.14.10
So we should revert the change and stay with 3.14.4 as long as we can't ensure that the new version is working for all users. I'm sorry for the circumstances.
