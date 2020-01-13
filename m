From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Merge pull request #77608 from phi-gamma/olm-remove-typing
Date: Mon, 13 Jan 2020 11:37:18 +0000
Message-ID: <77608.c573622501@nixpkgs.nixlore.dev>
In-Reply-To: <77608@nixpkgs.nixlore.dev>
References: <77608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77608#issuecomment-573622501
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say either mark disable the python2 build `disabled = !isPy3k;` or include typing conditionally for python2, if python2 is still supported by this library and including `typing` make the build fixed.
