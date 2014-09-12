From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add MuseScore 1.3.
Date: Fri, 12 Sep 2014 13:00:55 +0000
Message-ID: <4049.c55398846@nixpkgs.nixlore.dev>
In-Reply-To: <4049@nixpkgs.nixlore.dev>
References: <4049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4049#issuecomment-55398846
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On startup I get the following error messages:

```
Error loading plugin
"/nix/store/kdcgz2iym1lymkxv6ixfbqzq9kwqvmgf-musescore-1.3/share/mscore-1.3/plugins/musescore.com/musescore.com.js" line 969:
ReferenceError: Can't find variable: QByteArray

Error loading plugin
"/nix/store/kdcgz2iym1lymkxv6ixfbqzq9kwqvmgf-musescore-1.3/share/mscore-1.3/plugins/abc_import/abc_import.js" line 56:
ReferenceError: Can't find variable: QDir

Error loading plugin
"/nix/store/kdcgz2iym1lymkxv6ixfbqzq9kwqvmgf-musescore-1.3/share/mscore-1.3/plugins/colornotes.js" line 30:
ReferenceError: Can't find variable: QColor
```

Also when I try to use the plugins I get errors. Do you have those issues too? Perhaps it matters that I use KDE.
