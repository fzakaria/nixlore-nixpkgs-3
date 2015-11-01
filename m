From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error installing python2.7-pandas-0.16.2 package
Date: Sun, 01 Nov 2015 03:37:47 +0000
Message-ID: <9207.c152791605@nixpkgs.nixlore.dev>
In-Reply-To: <9207@nixpkgs.nixlore.dev>
References: <9207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9207#issuecomment-152791605
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Sorry for not responding to the now merged pull. I think, the whole TestClipboard test suite should be disabled on darwin. It's now failing on another test:

```
test_round_trip_frame (pandas.io.tests.test_clipboard.TestClipboard) ... /bin/sh: pbcopy: command not
 found
/bin/sh: pbcopy: command not found
/bin/sh: pbpaste: command not found
ERROR

======================================================================
ERROR: test_round_trip_frame (pandas.io.tests.test_clipboard.TestClipboard)
----------------------------------------------------------------------
```
