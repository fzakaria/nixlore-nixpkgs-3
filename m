From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: optimus -b primus
Date: Mon, 12 Oct 2015 15:16:57 +0000
Message-ID: <10282.c147431270@nixpkgs.nixlore.dev>
In-Reply-To: <10282@nixpkgs.nixlore.dev>
References: <10282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10282#issuecomment-147431270
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gone though `bumblebee` derivation -- we don't indeed support `primus` in optirun. Instead we provide another `primus` derivation which supplies `primusrun`.
