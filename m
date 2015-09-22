From: "martinklepsch" <martinklepsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Add saws python package
Date: Tue, 22 Sep 2015 22:01:52 +0000
Message-ID: <10007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10007
X-GitHub-Login: martinklepsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello. This is my first real PR to nixpkgs.

It's not 100% done yet I'm afraid but now is probably a good time to get feedback/advice.

The last hurdle I'm facing is that when trying to install `python3.4-saws-0.1.1` it fails because it cant find `awscli`. For some reason this works fine with `python2.7-saws-0.1.1`. I'm lost on the quest figuring out why that is.

```
Searching for awscli>=1.7.46

Note: Bypassing https://pypi.python.org/simple/awscli/ (disallowed host; see http://bit.ly/1dg9ijs for details).

Couldn't find index page for 'awscli' (maybe misspelled?)
Scanning index of all packages (this may take a while)

Note: Bypassing https://pypi.python.org/simple/ (disallowed host; see http://bit.ly/1dg9ijs for details).

No local packages or download links found for awscli>=1.7.46
```

We should probably wait merging this until https://github.com/donnemartin/saws/issues/22 is done.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10007
base-commit: 3ef2f54fa39cc6e4d44315bea92136448b137647
