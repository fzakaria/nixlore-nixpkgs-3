From: "davorb" <davorb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl warning: setting locale failed
Date: Tue, 04 Oct 2016 03:35:39 +0000
Message-ID: <8398.c251287741@nixpkgs.nixlore.dev>
In-Reply-To: <8398@nixpkgs.nixlore.dev>
References: <8398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8398#issuecomment-251287741
X-GitHub-Login: davorb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone else is having this issue, I fixed it by adding the following to my `.zshrc`:

```
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
```
