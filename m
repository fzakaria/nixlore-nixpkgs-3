From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.supervise_api: 0.4.0 -> 0.5.3
Date: Fri, 04 May 2018 18:42:57 +0000
Message-ID: <39931.c386696976@nixpkgs.nixlore.dev>
In-Reply-To: <39931@nixpkgs.nixlore.dev>
References: <39931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39931#issuecomment-386696976
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this only support Python 3? In that case, you should add `disabled = !isPy3k`.
