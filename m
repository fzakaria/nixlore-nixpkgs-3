From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox developer edition package runs as "firefox"
Date: Fri, 08 May 2020 22:03:55 +0000
Message-ID: <30905.c626040515@nixpkgs.nixlore.dev>
In-Reply-To: <30905@nixpkgs.nixlore.dev>
References: <30905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30905#issuecomment-626040515
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems fixed already. The following will not find firefox:

```
$ nix-shell --pure -p firefox-devedition-bin --command firefox
```
