From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-mpd: init at 1.1.0
Date: Sun, 29 Sep 2019 12:03:17 +0000
Message-ID: <69877.r294681057@nixpkgs.nixlore.dev>
In-Reply-To: <69877@nixpkgs.nixlore.dev>
References: <69877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69877#pullrequestreview-294681057
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, just now noticed these :(.

after you apply the changes I would do:
```
git status # ensure you only have relevant changes
git add .
git commit --amend --no-edit
git push jakestanger rofi-mpd --force
```
