From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox extension that uses native messaging does not work
Date: Fri, 12 Apr 2024 14:04:22 +0000
Message-ID: <47340.c2051827366@nixpkgs.nixlore.dev>
In-Reply-To: <47340@nixpkgs.nixlore.dev>
References: <47340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47340#issuecomment-2051827366
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry. I just tried, and the problem is still there even after restarting firefox. Same error:
```
Error: No such native application com.github.browserpass.native
```
I do have in my config:
```
programs.browserpass.enable = true;
programs.firefox.enable = true;
```
