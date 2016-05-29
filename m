From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: screen dies when ssh connection closes
Date: Sun, 29 May 2016 09:59:37 +0000
Message-ID: <15798.c222352486@nixpkgs.nixlore.dev>
In-Reply-To: <15798@nixpkgs.nixlore.dev>
References: <15798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15798#issuecomment-222352486
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to an example in `man systemd-run`:

```
systemd-run --scope --user screen
```
