From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome insists to open .html files with "Signal Desktop" application eventhough it has no association
Date: Fri, 01 May 2020 18:54:37 +0000
Message-ID: <86314.c622515982@nixpkgs.nixlore.dev>
In-Reply-To: <86314@nixpkgs.nixlore.dev>
References: <86314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86314#issuecomment-622515982
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small tip: There's the command `gio` from the `nixpkgs.glib` which maybe useful in tracking down mime associations with:

```
gio mime
```
