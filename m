From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: D-Bus connection created before QCoreApplication
Date: Tue, 17 Feb 2015 21:19:36 +0000
Message-ID: <6405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6405
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed this message in my `~/.xsession-errors` while starting different KDE applications:

```
$ konsole
QDBusConnection: session D-Bus connection created before QCoreApplication. Application may misbehave.
```

Good news is that applications seems to work without problems. Does anyone have the same warn message?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6405
