From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: add 1.6 compiler and packages
Date: Thu, 18 Feb 2016 00:36:07 +0000
Message-ID: <13084.c185479090@nixpkgs.nixlore.dev>
In-Reply-To: <13084@nixpkgs.nixlore.dev>
References: <13084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13084#issuecomment-185479090
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into a test failure on OS X:

```
--- FAIL: TestDwarfAranges (0.83s)
    runtime-lldb_test.go:218: Missing aranges section
FAIL
FAIL    runtime 21.068s
```
