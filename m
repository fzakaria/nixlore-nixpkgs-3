From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt: update to 5.12.3
Date: Tue, 23 Apr 2019 07:07:49 +0000
Message-ID: <57042.c485670889@nixpkgs.nixlore.dev>
In-Reply-To: <57042@nixpkgs.nixlore.dev>
References: <57042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57042#issuecomment-485670889
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime 5.12.3 has been released.

https://blog.qt.io/blog/2019/04/17/qt-5-12-3-released/

 Simply adapting `pkgs/development/libraries/qt-5/5.12/fetch.sh` and running

```bash
maintainers/scripts/fetch-kde-qt.sh pkgs/development/libraries/qt-5/5.12
```

is not enough. Many patches do not apply anymore.
