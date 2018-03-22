From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium update on NixOS 17.09 breaks Ctrl-C (copy)
Date: Thu, 22 Mar 2018 09:27:43 +0000
Message-ID: <37314.c375231857@nixpkgs.nixlore.dev>
In-Reply-To: <37314@nixpkgs.nixlore.dev>
References: <37314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37314#issuecomment-375231857
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c thanks for the ping

As far as I remember, all those patches were fixing gcc 7.3 issues. As I understand, only beta (or even dev) should be ready for gcc 7.3. We can either try to use older GCC or look for even more patches from bleeding edge of the master branch.

Unfortunately I won't be able to work on this in coming several days, so if anyone is up for it, please go ahead and try this.
