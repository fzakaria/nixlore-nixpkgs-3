From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [OpenTTD] Missing assets
Date: Fri, 15 Jan 2016 08:05:01 +0000
Message-ID: <12400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12400
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[sven@nixos:~]$ nixos-version
15.09.911.53286a8 (Dingo)
```

After installing the OpenTTD package, I found that no assets appeared to be included with - OpenGFX, OpenSFX and OpenMSX are all missing. While it asks to download OpenGFX upon startup, the rest doesn't get downloaded automatically, which hampers user experience.

Wouldn't it be a good idea to package along these assets by default, given that they're the de facto standard asset packages for OpenTTD nowadays? I believe other distributions do the same.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12400
