From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screengrab: init at 2016-02-24
Date: Fri, 14 Oct 2016 23:03:35 +0000
Message-ID: <19561.c253940070@nixpkgs.nixlore.dev>
In-Reply-To: <19561@nixpkgs.nixlore.dev>
References: <19561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19561#issuecomment-253940070
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am packaging [screengrab](https://github.com/QtDesktop/screengrab) (crossplatform tool for fast making screenshots, an optional application of the LXQt desktop).

Unfortunately the binary is not working:

```
$ result/bin/screengrab 
result/bin/screengrab: error while loading shared libraries: libuploader.so.1.0.0: cannot open shared object file: No such file or directory
```

I need some help in fixing this issue before completing the PR.
