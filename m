From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow imports in submodules
Date: Thu, 06 Jun 2013 19:59:18 +0000
Message-ID: <598.c19070169@nixpkgs.nixlore.dev>
In-Reply-To: <598@nixpkgs.nixlore.dev>
References: <598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598#issuecomment-19070169
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is non-unique keys in the module closure. I will try to find a good solution.
