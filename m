From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scarab: Add version test
Date: Sat, 02 Jan 2027 13:25:13 +0000
Message-ID: <345209.c8307861537@nixpkgs.nixlore.dev>
In-Reply-To: <345209@nixpkgs.nixlore.dev>
References: <345209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345209#issuecomment-8307861537
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why closing the PR ?

Because the package already has

```
nativeInstallCheckInputs = [ versionCheckHook ];
doInstallCheck = true;
```

:) I think I missed that between filing this PR in 2024 and taking it back up now.
