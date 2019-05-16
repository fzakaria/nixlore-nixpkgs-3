From: "ilikeavocadoes" <ilikeavocadoes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyditz: init at 0.10.3
Date: Thu, 16 May 2019 09:18:59 +0000
Message-ID: <49637.c492988972@nixpkgs.nixlore.dev>
In-Reply-To: <49637@nixpkgs.nixlore.dev>
References: <49637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49637#issuecomment-492988972
X-GitHub-Login: ilikeavocadoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now (with or without the suggested modifications) the build fails with 

```
Download error on https://pypi.org/simple/setuptools-scm/: [Errno -2] Name or service not known -- Some packages may not be found!
Couldn't find index page for 'setuptools_scm' (maybe misspelled?)
```
Any idea what causes this?
