From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde5 konsole terminal isn't working: displaying hundreds of tiny unreadable lines
Date: Wed, 30 Mar 2016 12:15:28 +0000
Message-ID: <13519.c203402875@nixpkgs.nixlore.dev>
In-Reply-To: <13519@nixpkgs.nixlore.dev>
References: <13519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13519#issuecomment-203402875
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you checked https://bugs.kde.org/ ?
I have the issue that `kde5.konsole` doesn't show any text. The shell does seem to work.

How is the CPU usage of konsole? And of other applications using the terminal part? (E.g. dolphin and kate when the terminal is active)

```
QCoreApplication::arguments: Please instantiate the QApplication object first
QDBusConnection: session D-Bus connection created before QCoreApplication. Application may misbehave.
```
