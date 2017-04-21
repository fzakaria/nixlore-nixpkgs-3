From: "4levels" <4levels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOps deploy build fails when using +1000 keys - bash argument list too long
Date: Fri, 21 Apr 2017 12:02:02 +0000
Message-ID: <25057.c296172697@nixpkgs.nixlore.dev>
In-Reply-To: <25057@nixpkgs.nixlore.dev>
References: <25057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25057#issuecomment-296172697
X-GitHub-Login: 4levels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @domenkozar,

All I can see with my limited python skills is that the function `logged_exec` seems related as well:

https://github.com/NixOS/nixops/blob/master/nixops/util.py#L46

But I'm sure you've already seen that as well.  I hope there is a similar workaround for this!

Kind regards,
