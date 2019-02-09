From: "probitlabs" <probitlabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding KDE's KTouch typing tutor
Date: Sat, 09 Feb 2019 13:06:37 +0000
Message-ID: <36984.c462043090@nixpkgs.nixlore.dev>
In-Reply-To: <36984@nixpkgs.nixlore.dev>
References: <36984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36984#issuecomment-462043090
X-GitHub-Login: probitlabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] I was able to run the program by running ktouch after dropping into a shell with it via `nix run nixpkgs.kdeApplications.ktouch`, though.

Strangely, I am unable.

```
[I] $ nix run nixpkgs.kdeApplications.ktouch
error: attribute 'ktouch' in selection path 'nixpkgs.kdeApplications.ktouch' not found
```
