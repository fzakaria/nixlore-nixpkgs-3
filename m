From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.bayespy: init at 0.5.10
Date: Sun, 03 Sep 2017 09:00:40 +0000
Message-ID: <28919.c326792935@nixpkgs.nixlore.dev>
In-Reply-To: <28919@nixpkgs.nixlore.dev>
References: <28919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28919#issuecomment-326792935
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps it mixes modules from the source package and the installed package as there are both absolute and relative imports in the modules. And that causes some issues.
