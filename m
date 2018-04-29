From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notary: fix build
Date: Sun, 29 Apr 2018 21:11:03 +0000
Message-ID: <39684.c385282075@nixpkgs.nixlore.dev>
In-Reply-To: <39684@nixpkgs.nixlore.dev>
References: <39684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39684#issuecomment-385282075
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds fine but your patches have a side effect:
```
 $ ./notary  version
notary
 Version:    
 Git commit: 
```
Now this isn't crucial but if it would be great if you could at least patch the version number in there somehow (users probably don't care about the git commit anyway).
