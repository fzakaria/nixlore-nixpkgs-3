From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install a new KDE theme
Date: Sat, 28 Dec 2019 16:19:10 +0000
Message-ID: <76615.c569429718@nixpkgs.nixlore.dev>
In-Reply-To: <76615@nixpkgs.nixlore.dev>
References: <76615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76615#issuecomment-569429718
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A peek into my logs reveals this error: 

```
org.kde.knewstuff.core: Command ' "kpackagetool5 -t Plasma/LookAndFeel -i /tmp/Sweet.tar.gz" ' failed with code 4
```

And when I try to run that command manually, I get: 

```
Error: Installation of /tmp/Sweet.tar.gz failed: Could not install dependency: 'kns://colorschemes.knsrc/api.kde-look.org/1294011'
```
