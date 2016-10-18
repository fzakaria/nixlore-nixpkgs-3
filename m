From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oblogout: init at 0.2
Date: Tue, 18 Oct 2016 23:50:35 +0000
Message-ID: <19667.c254672008@nixpkgs.nixlore.dev>
In-Reply-To: <19667@nixpkgs.nixlore.dev>
References: <19667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19667#issuecomment-254672008
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`oblogout` looks for a configuration file in `/etc`:

```
$ result/bin/oblogout 
2016-10-18 21:49:39,791 - root - ERROR - Invalid config file: /etc/oblogout.conf
```

How to handle that in NixOS?
