From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.6.3 -> 1.7.0
Date: Sat, 20 Jul 2019 13:39:25 +0000
Message-ID: <65150.c513468439@nixpkgs.nixlore.dev>
In-Reply-To: <65150@nixpkgs.nixlore.dev>
References: <65150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65150#issuecomment-513468439
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to run after build.

```
Fatal error: PyQt5.QtQml is required to run qutebrowser but could not be imported! Maybe it's not installed?

The error encountered was:
No module named 'PyQt5.QtQml'
```
