From: "martinklepsch" <martinklepsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add saws python package
Date: Wed, 23 Sep 2015 11:14:11 +0000
Message-ID: <10007.c142571020@nixpkgs.nixlore.dev>
In-Reply-To: <10007@nixpkgs.nixlore.dev>
References: <10007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10007#issuecomment-142571020
X-GitHub-Login: martinklepsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar even with the change you suggested I keep getting:

```
Searching for awscli>=1.7.46

Note: Bypassing https://pypi.python.org/simple/awscli/ (disallowed host; see http://bit.ly/1dg9ijs for details).

Couldn't find index page for 'awscli' (maybe misspelled?)
Scanning index of all packages (this may take a while)

Note: Bypassing https://pypi.python.org/simple/ (disallowed host; see http://bit.ly/1dg9ijs for details).

No local packages or download links found for awscli>=1.7.46
error: Could not find suitable distribution for Requirement.parse('awscli>=1.7.46')
```
