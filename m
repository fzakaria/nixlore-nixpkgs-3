From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: weechat: ImportError: No module named _sysconfigdata_nd
Date: Thu, 22 Mar 2018 13:01:47 +0000
Message-ID: <11646.c375296622@nixpkgs.nixlore.dev>
In-Reply-To: <11646@nixpkgs.nixlore.dev>
References: <11646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11646#issuecomment-375296622
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary to build without python support as a workaround: https://github.com/NixOS/nixpkgs/pull/37622
