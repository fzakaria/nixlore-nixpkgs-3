From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gcc8: init at 8.1.0
Date: Sat, 05 May 2018 21:39:00 +0000
Message-ID: <39866.c386836863@nixpkgs.nixlore.dev>
In-Reply-To: <39866@nixpkgs.nixlore.dev>
References: <39866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39866#issuecomment-386836863
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

gcc8 is failing on x86_64-darwin:

Job: https://hydra.nixos.org/job/nixpkgs/trunk/gcc8.x86_64-darwin

Not sure what's going on. Clang gives this error:

```
clang-5.0: error: unsupported option '--gstabs'
```
