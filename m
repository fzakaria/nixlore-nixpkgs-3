From: "frankitox" <frankitox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation for how to create patch files
Date: Wed, 26 Nov 2025 03:35:47 +0000
Message-ID: <31684.c3578857776@nixpkgs.nixlore.dev>
In-Reply-To: <31684@nixpkgs.nixlore.dev>
References: <31684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31684#issuecomment-3578857776
X-GitHub-Login: frankitox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If not interested in the `git add` ceremony and just using `diff -u file1 file2` you can use:

```nix
  patchFlags = [
    "-p0"
  ];
```
