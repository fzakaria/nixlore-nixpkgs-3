From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xournal: Support gtk with quartz or x11 backend
Date: Fri, 13 Jan 2017 10:07:33 +0000
Message-ID: <21842.c272406908@nixpkgs.nixlore.dev>
In-Reply-To: <21842@nixpkgs.nixlore.dev>
References: <21842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21842#issuecomment-272406908
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the binaries suffer from #12346 

interim this does workaround it:

```
DYLD_FRAMEWORK_PATH=/System/Library/Frameworks ./result/bin/xournal
```
