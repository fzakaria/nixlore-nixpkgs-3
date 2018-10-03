From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshot-qt: 2.4.2 -> 2.4.3
Date: Wed, 03 Oct 2018 16:32:19 +0000
Message-ID: <47745.c426705201@nixpkgs.nixlore.dev>
In-Reply-To: <47745@nixpkgs.nixlore.dev>
References: <47745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47745#issuecomment-426705201
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ openshot-qt
Compiled translation resources missing!
Loading translations from: /nix/store/g6brfdi2yxdaa1m0yc42mzdd6bbsmykc-openshot-qt-2.4.3/lib/python3.6/site-packages/openshot_qt/language
Loaded modules from installed directory: /nix/store/g6brfdi2yxdaa1m0yc42mzdd6bbsmykc-openshot-qt-2.4.3/lib/python3.6/site-packages/openshot_qt
      launch:INFO ------------------------------------------------
      launch:INFO    OpenShot (version 2.4.3)
      launch:INFO ------------------------------------------------
         app:INFO openshot-qt version: 2.4.3
         app:INFO libopenshot version: 0.2.1
         app:INFO platform: Linux-4.18.11-x86_64-with-glibc2.3.4
         app:INFO processor:
         app:INFO machine: x86_64
         app:INFO python version: 3.6.6
         app:INFO qt5 version: 5.11.1
         app:INFO pyqt5 version: 5.10.1
    language:INFO Qt Detected Languages: ['en-DK']
    language:INFO LANG Environment Variable: en_US.UTF-8
    language:INFO LOCALE Environment Variable:
    language:INFO OpenShot Preference Language: Default
```

needs an upgrade of libopenshot as well.
