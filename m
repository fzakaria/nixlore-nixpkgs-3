From: "Zildj1an" <Zildj1an@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minikube fixes and hyperkit driver
Date: Wed, 26 Aug 2020 01:35:00 +0000
Message-ID: <40188.c680408171@nixpkgs.nixlore.dev>
In-Reply-To: <40188@nixpkgs.nixlore.dev>
References: <40188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40188#issuecomment-680408171
X-GitHub-Login: Zildj1an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So a compile error in xen?
> 
> ```
> dsdt_anycpu.c:7495:28: error: 'dsdt_anycpu' undeclared here (not in a function); did you mean 'dsdt_anycpu_len'?
>  int dsdt_anycpu_len=sizeof(dsdt_anycpu);
>                             ^~~~~~~~~~~
>                             dsdt_anycpu_len
> ```

Did you solve this error? Thanks!
