From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix the pip package
Date: Tue, 16 Feb 2016 15:15:47 +0000
Message-ID: <13035.c184723617@nixpkgs.nixlore.dev>
In-Reply-To: <13035@nixpkgs.nixlore.dev>
References: <13035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13035#issuecomment-184723617
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased it, but it doesn't build for me due to unrelated error:

```
ImportError: Start directory is not importable: '/nix/store/3ykhlhc5mg0q28hwn9csbqlpz4xwfjrv-python2.7-setuptools-20.0/lib/python2.7/site-packages/setuptools-20.0-py2.7.egg/setuptools'
builder for ‘/nix/store/d6ziy6p74k06aicnlp9cc39ymzs8b9yl-python2.7-funcsigs-0.4.drv’ failed with exit code 1
```
