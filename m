From: "pjan" <pjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: urlview not working on OSX
Date: Tue, 23 Jan 2018 23:44:12 +0000
Message-ID: <34210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34210
X-GitHub-Login: pjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
urlview is not opening links in browser on OSX / Darwin


### Steps to reproduce
1) `echo "https://google.com" | urlview`
2) select the link & 2 times CR
3) should open the url in the browser but it doesn't

## Technical details
not relevant

In homebrew, this is solved by patching the source with setting the `default command` to `open` ([ref](https://github.com/Homebrew/homebrew-core/blob/master/Formula/urlview.rb#L23)).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34210
