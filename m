From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-url: URLs containing special characters are not supported
Date: Tue, 26 Jul 2016 19:22:21 +0000
Message-ID: <6165.c235376361@nixpkgs.nixlore.dev>
In-Reply-To: <6165@nixpkgs.nixlore.dev>
References: <6165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6165#issuecomment-235376361
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) still an issue

```
rasen@Larry ~ % nix-prefetch-url http://www.youneedabudget.com/CDNOrigin/download/ynab4/liveCaptive/Win/YNAB%204_4.3.656_Setup.exe
downloading ‘http://www.youneedabudget.com/CDNOrigin/download/ynab4/liveCaptive/Win/YNAB%204_4.3.656_Setup.exe’... [0/0 [19395/20656 KiB, 2690.8 KiB/s]
error: invalid character ‘%’ in name ‘YNAB%204_4.3.656_Setup.exe’
```
