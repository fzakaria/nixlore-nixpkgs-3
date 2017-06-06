From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: add valgrind support
Date: Tue, 06 Jun 2017 12:48:34 +0000
Message-ID: <26418.c306475651@nixpkgs.nixlore.dev>
In-Reply-To: <26418@nixpkgs.nixlore.dev>
References: <26418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26418#issuecomment-306475651
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making a core package like mesa dependent on valgrind doesn't seem very desirable to me.

Surely mesa doesn't need to depend on valgrind just to install a suppression file?
