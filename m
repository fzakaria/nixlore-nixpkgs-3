From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlterm: Disable darwin compilaton
Date: Tue, 14 Jun 2016 01:09:06 +0000
Message-ID: <16204.c225753619@nixpkgs.nixlore.dev>
In-Reply-To: <16204@nixpkgs.nixlore.dev>
References: <16204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16204#issuecomment-225753619
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Right Way is to know the software well enough to infer what platforms it will run on. If you're unsure, it makes sense to go with what upstream claims or the general platform you've tested it on as a first approximation. I think `"x86_64-linux"` is excessively conservative (note that `pkgsi686Linux.foo` should give a reasonable indication whether `foo` will build on i686 as well).
