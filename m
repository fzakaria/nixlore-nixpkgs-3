From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox extension that uses native messaging does not work
Date: Tue, 25 Sep 2018 16:27:42 +0000
Message-ID: <47340.c424412014@nixpkgs.nixlore.dev>
In-Reply-To: <47340@nixpkgs.nixlore.dev>
References: <47340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47340#issuecomment-424412014
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if I wasn't clear but this is the problem actually, both options were already set:
```
nixpkgs.config.firefox.enableBrowserpass = true; 
nixpkgs.config.firefox.enableGnomeExtensions = true; 
```
But the extensions were not working and Firefox was still complaining that it can't find the extensions with errors like:
```
No such native application com.dannyvankooten.browserpass
```
