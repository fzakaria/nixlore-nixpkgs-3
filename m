From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm7: replace patch with official upstream commit
Date: Fri, 01 Feb 2019 17:25:58 +0000
Message-ID: <54998.c459800086@nixpkgs.nixlore.dev>
In-Reply-To: <54998@nixpkgs.nixlore.dev>
References: <54998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54998#issuecomment-459800086
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Picked to `staging-next`.  LLVM 7 still isn't even a large rebuild:
```
Estimating rebuild amount by counting changed Hydra jobs.
    172 x86_64-darwin
   1058 x86_64-linux
```
