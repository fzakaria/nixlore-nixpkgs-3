From: "AdsonCicilioti" <AdsonCicilioti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hid_apple kernel module parameters not working
Date: Wed, 01 Dec 2021 13:46:08 +0000
Message-ID: <20906.c983656298@nixpkgs.nixlore.dev>
In-Reply-To: <20906@nixpkgs.nixlore.dev>
References: <20906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20906#issuecomment-983656298
X-GitHub-Login: AdsonCicilioti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have been using this without issue for a little while now.
> 
> ```
>   boot.extraModprobeConfig = ''
>       options hid_apple fnmode=2
>   '';
>   boot.kernelModules = [ "hid-apple"  ];
> ```

Thanks!!
