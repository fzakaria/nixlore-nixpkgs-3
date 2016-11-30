From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [feature request] mysql_fdw for postgresql
Date: Wed, 30 Nov 2016 11:45:45 +0000
Message-ID: <9054.c263854256@nixpkgs.nixlore.dev>
In-Reply-To: <9054@nixpkgs.nixlore.dev>
References: <9054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9054#issuecomment-263854256
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way you would normally do this is by providing `mysql_fdw` in `extraPlugins` configuration option for the NixOS PostgreSQL service. If you're still interested in this issue could you try that? Otherwise, this issue should probably be closed.
