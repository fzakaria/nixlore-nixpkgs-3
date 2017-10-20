From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrum: excluded plugins into arguments
Date: Fri, 20 Oct 2017 15:55:14 +0000
Message-ID: <30387.c338247377@nixpkgs.nixlore.dev>
In-Reply-To: <30387@nixpkgs.nixlore.dev>
References: <30387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30387#issuecomment-338247377
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it'd be more convenient to pass the plugins as names instead, which would then add whatever packages are necessary. Otherwise, the user needs to know which python package set to use, which packages to add and so on.

Also, I think it's cleaner to rely on the list itself to carry information about whether to enable plugins than to use a separate parameter.
