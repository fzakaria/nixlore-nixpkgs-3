From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scotch package broken when installing on Debian
Date: Mon, 23 Jan 2017 10:29:20 +0000
Message-ID: <21989.c274451348@nixpkgs.nixlore.dev>
In-Reply-To: <21989@nixpkgs.nixlore.dev>
References: <21989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21989#issuecomment-274451348
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/22049

Solved through this. Key insight was to specify the `flex` version.
