From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hakyll package on 20.03 has preview server disabled
Date: Tue, 21 Apr 2020 14:21:24 +0000
Message-ID: <85670.c617211368@nixpkgs.nixlore.dev>
In-Reply-To: <85670@nixpkgs.nixlore.dev>
References: <85670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85670#issuecomment-617211368
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm the issue, I just stumbled on exactly the same issue after upgrading to 20.03 today :disappointed: 

I think ideally the default flags should respect the default, that is all enabled except `buildwebsite`.

In the mean time, if anyone has a workaround, I'd be interested!
