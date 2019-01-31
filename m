From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] picard: 2.1.0 -> 2.1.2
Date: Thu, 31 Jan 2019 18:57:10 +0000
Message-ID: <55000.c459463294@nixpkgs.nixlore.dev>
In-Reply-To: <55000@nixpkgs.nixlore.dev>
References: <55000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55000#issuecomment-459463294
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removed doCheck = false due to redundancy, according to NixPkgs manual

`buildPython*` is a special case, it sets `doCheck = true` by default. However, tests seem to work just fine.
