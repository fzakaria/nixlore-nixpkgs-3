From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slimserver: 7.9.1 -> 7.9.2
Date: Fri, 10 Apr 2020 07:06:57 +0000
Message-ID: <82296.c611910018@nixpkgs.nixlore.dev>
In-Reply-To: <82296@nixpkgs.nixlore.dev>
References: <82296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82296#issuecomment-611910018
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following options might help:

```
    --logfile        => Specify a file for error logging.  Specify 'syslog' to log to syslog.
    --logging        => Enable logging for the specified comma separated categories
```
