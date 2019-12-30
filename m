From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bugwarrior: depend on jira, remove unused test deps
Date: Mon, 30 Dec 2019 21:36:05 +0000
Message-ID: <66234.c569803341@nixpkgs.nixlore.dev>
In-Reply-To: <66234@nixpkgs.nixlore.dev>
References: <66234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66234#issuecomment-569803341
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a problem with taskw -> tox -> importlib-metadata on python 3.5-3.7.
