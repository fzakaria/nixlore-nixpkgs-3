From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug Fix Bonanza: Triage Vulnerabilities Since 16.03 (Vulnerability Roundup 1)
Date: Fri, 23 Sep 2016 22:15:57 +0000
Message-ID: <18856.c249315278@nixpkgs.nixlore.dev>
In-Reply-To: <18856@nixpkgs.nixlore.dev>
References: <18856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18856#issuecomment-249315278
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For libircclient there is a patch here: https://sourceforge.net/p/libircclient/bugs/26/ but I wasn't able to get it to work. 

``` nix
    (fetchpatch {
      url = https://sourceforge.net/p/libircclient/bugs/_discuss/thread/53e55aec/2684/attachment/libircclient-cipher-suite.diff;
      sha256 = "0cm5pwhc39lpdzg8vhi5rcwpljg3yckq33dxwvfq591cmznnlnw5";
    })
```
