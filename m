From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM crashes with multiple monitors
Date: Sat, 24 Jun 2017 11:45:55 +0000
Message-ID: <26791.c310833910@nixpkgs.nixlore.dev>
In-Reply-To: <26791@nixpkgs.nixlore.dev>
References: <26791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26791#issuecomment-310833910
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only slightly related issue which has existed for quite some time is that ksplashqml sometimes causes the nouveau driver to crash during login. But on the machine with intel graphics there are no issues and no problems with the nvidia driver either.

On my test machine, I'm using radeonsi drivers. So far, these have not been affected by the problems plaguing nouveau, but next I will have to test with some other driver.
