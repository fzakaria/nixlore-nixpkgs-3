From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Unity3D package
Date: Fri, 03 Jun 2016 20:44:29 +0000
Message-ID: <15793.c223689844@nixpkgs.nixlore.dev>
In-Reply-To: <15793@nixpkgs.nixlore.dev>
References: <15793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15793#issuecomment-223689844
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly I had no luck fixing bug reporter for now -- I keep getting this after fixing Qt plugin path:

```
xkbcommon: ERROR: failed to add default include path auto
Qt: Failed to create XKB context!
Use QT_XKB_CONFIG_ROOT environmental variable to provide an additional search 
path, add ':' as separator to provide several search paths and/or make sure 
that XKB configuration data directory contains recent enough contents, to 
update please see http://cgit.freedesktop.org/xkeyboard-config/ .
```

No idea how to fix that!
