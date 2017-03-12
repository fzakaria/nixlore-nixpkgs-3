From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "Merge pull request #23602 from periklis/topic_qt57_darwin""
Date: Sun, 12 Mar 2017 10:57:11 +0000
Message-ID: <23764.c285936924@nixpkgs.nixlore.dev>
In-Reply-To: <23764@nixpkgs.nixlore.dev>
References: <23764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23764#issuecomment-285936924
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the linux builds are green, a few of the qt packages still fail on darwin but those are not new. It looks good to merge unless you also want to fix those.

- [ ] `qt75.qtdeclarative`
- [ ] `qt75.qtscript`
- [ ] `qt57.qttranslations`
```
ln: failed to create symbolic link '/nix/store/8fyyk7l2c0cvdf3k7kiq25d2ncm65zvc-qtdeclarative-5.7.1/lib/QtConcurrent.framework': File exists
builder for ‘/nix/store/cwa4h2v3rffwkqixbbvfvz2xbqkzhhwj-qtdeclarative-5.7.1.drv’ failed with exit code 1
```
