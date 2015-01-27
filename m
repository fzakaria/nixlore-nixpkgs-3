From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Moved myhostname before dns in nsswitch
Date: Tue, 27 Jan 2015 12:47:09 +0000
Message-ID: <6004.c71642441@nixpkgs.nixlore.dev>
In-Reply-To: <6004@nixpkgs.nixlore.dev>
References: <6004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6004#issuecomment-71642441
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream recommends against this:

```
It is recommended to place "myhostname" last in the nsswitch.conf line to make sure that this mapping is only used as fallback, and any DNS or /etc/hosts based mapping takes precedence.
```

http://www.freedesktop.org/software/systemd/man/nss-myhostname.html
