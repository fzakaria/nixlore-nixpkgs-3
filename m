From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Shared libuv in io.js and Node.js
Date: Mon, 23 Feb 2015 10:10:06 +0000
Message-ID: <6513.c75516885@nixpkgs.nixlore.dev>
In-Reply-To: <6513@nixpkgs.nixlore.dev>
References: <6513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6513#issuecomment-75516885
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok let's merge this, thanks. Will revert in case there's any regression with node.

Please note that iojs packages are prefixed with `node-` instead of `iojs-`. That should be changed.
