From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: font-manager looks terrible
Date: Wed, 28 Dec 2016 11:10:16 +0000
Message-ID: <21454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21454
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


![font-manager-broken](https://cloud.githubusercontent.com/assets/23479333/21520672/6621b3f0-ccf6-11e6-9718-92922b8e7b05.png)
command executed: `font-manager`

Output:

```
[WARNING 12:05:15] Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
[WARNING 12:05:15] [Gtk] Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/bullet-symbolic.svg.This may indicate that pixbuf loaders or the mime database could not be found.
```
## Issue description
The UI looks rather broken. E.g. the text on the left column is hardly visible, even though the window is more than large enough to display the text. From my memory this does work on other operating systems, so something must have gone wrong in the packaging. 


### Steps to reproduce
I am running it inside KDE4. 

## Technical details
16.09.git.81428dd (Flounder)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21454
