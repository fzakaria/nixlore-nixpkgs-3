From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xautolock service failed to execute locker
Date: Thu, 01 Feb 2018 01:41:16 +0000
Message-ID: <34371.c362130443@nixpkgs.nixlore.dev>
In-Reply-To: <34371@nixpkgs.nixlore.dev>
References: <34371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34371#issuecomment-362130443
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj 
I think the `lockerPackage` solution if a little bit imperfect because it cannot work if user uses `slock`, which requires to be executed using `/run/wrappers/bin/slock`. (because it requires setuid)
However, I'm quite satisfied with the second solution. Thank you for providing such great idea!
