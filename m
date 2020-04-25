From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Khronos Vulkan Samples not running
Date: Sat, 25 Apr 2020 12:53:22 +0000
Message-ID: <85817.c619375309@nixpkgs.nixlore.dev>
In-Reply-To: <85817@nixpkgs.nixlore.dev>
References: <85817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85817#issuecomment-619375309
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Place the library in LD_LIBRARY_PATH in the runtime environment, as you've done. This is easy, and convenient when initially experimenting with someone else's code, but impermanent, and an ugly hack if you distribute your software that way.

I think I will stick with this solution for now since my own application will be statically linked, so that shouldn't be a problem.

I am however going to looking into point 2 and 3, just to broaden my knowledge :).

Thanks for the reply, I will close this issue.
