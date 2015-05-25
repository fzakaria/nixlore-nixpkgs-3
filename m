From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login fails with lightdm
Date: Mon, 25 May 2015 10:39:13 +0000
Message-ID: <7902.c105201635@nixpkgs.nixlore.dev>
In-Reply-To: <7902@nixpkgs.nixlore.dev>
References: <7902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7902#issuecomment-105201635
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the problem about `pam_putenv` is that the daemon passes to the session child some NULL env variable. I think it's more about some variable being removed from default nixos configs... I'm digging more..
