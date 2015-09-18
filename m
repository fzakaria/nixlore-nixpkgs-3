From: "spencerjanssen" <spencerjanssen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flexget: depend on beautifulsoup 4.1.3
Date: Fri, 18 Sep 2015 21:52:38 +0000
Message-ID: <9933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9933
X-GitHub-Login: spencerjanssen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The beautifulsoup expression was recently updated to version 4.4,
flexget depends on version < 4.4.

Without this fix, flexget fails at run-time with:
```
pkg_resources.DistributionNotFound: The 'beautifulsoup4!=4.2.0,<4.4,>=4.1' distribution was not found and is required by FlexGet
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9933
base-commit: 7e2ae36f4e449f93273a2afab3f91e12f7cd6e0a
