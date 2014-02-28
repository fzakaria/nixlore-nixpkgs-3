From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Update to 1.9.0
Date: Fri, 28 Feb 2014 09:11:51 +0000
Message-ID: <1747.c36333050@nixpkgs.nixlore.dev>
In-Reply-To: <1747@nixpkgs.nixlore.dev>
References: <1747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1747#issuecomment-36333050
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git 1.9.0 works just fine for me:

```
[simons@work:/tmp/mini-httpd]$ git --version
git version 1.9.0

[simons@work:/tmp/mini-httpd]$ git submodule foreach pwd
Entering 'libscheduler'
/tmp/mini-httpd/libscheduler
```
