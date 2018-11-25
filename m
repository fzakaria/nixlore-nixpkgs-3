From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshot-qt: 2.4.2 -> 2.4.3
Date: Sun, 25 Nov 2018 12:33:25 +0000
Message-ID: <47745.c441437242@nixpkgs.nixlore.dev>
In-Reply-To: <47745@nixpkgs.nixlore.dev>
References: <47745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47745#issuecomment-441437242
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It starts the same but the GUI is actually translated after startup so translations _are_ loaded from the nix store

```shell
$ ./result/bin/openshot-qt
Compiled translation resources missing!
Loading translations from: /nix/store/91h4g63lnwhsachymypg35fhm1zl5s9z-openshot-qt-2.4.3/lib/python3.6/site-packages/openshot_qt/language
Loaded modules from installed directory: /nix/store/91h4g63lnwhsachymypg35fhm1zl5s9z-openshot-qt-2.4.3/lib/python3.6/site-packages/openshot_qt
      launch:INFO ------------------------------------------------
      launch:INFO    OpenShot (version 2.4.3)
      launch:INFO ------------------------------------------------
         app:INFO openshot-qt version: 2.4.3
         app:INFO libopenshot version: 0.2.2
         app:INFO platform: Linux-4.14.82-x86_64-with-glibc2.3.4
         app:INFO processor: 
         app:INFO machine: x86_64
         app:INFO python version: 3.6.6
         app:INFO qt5 version: 5.11.1
         app:INFO pyqt5 version: 5.10.1
    language:INFO Qt Detected Languages: ['fr']
    language:INFO LANG Environment Variable: fr_FR.UTF-8
    language:INFO LOCALE Environment Variable: 
    language:INFO OpenShot Preference Language: Default
```
