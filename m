From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xscreensaver: Enable perl modules needed for RSS image fetch
Date: Thu, 14 Mar 2019 08:01:14 +0000
Message-ID: <57629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57629
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To validate that it works, just execute, e.g.:

```
$ xscreensaver-getimage-file \
    https://www.nasa.gov/rss/dyn/lg_image_of_the_day.rss
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57629
base-commit: 4a7a9d165013224ac611bcb342841a3146703b11
