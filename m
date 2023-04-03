From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd's PermissionsStartOnly is deprecated
Date: Mon, 03 Apr 2023 12:08:52 +0000
Message-ID: <53852.c1494205434@nixpkgs.nixlore.dev>
In-Reply-To: <53852@nixpkgs.nixlore.dev>
References: <53852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53852#issuecomment-1494205434
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For NixOS 23.05:

```
❯ git grep PermissionsStartOnly | wc -l
37
```

Based on the maintenance data in there:

- go-neb: @mweinelt @maralorn 
- matomo: @florianjacob 
- neo4j: @patternspandemic @jonringer @erictapen 
- foundationdb: @thoughtpolice 
- tomcat: @danbst 
- dkimproxy-out: @Ekleog 
- blackfire: @shyim 

This would bring us to 30 with non-explicit maintainers on them, I will try to look in the Git history when I have time.
