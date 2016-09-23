From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel build error: "code model kernel does not support PIC mode"
Date: Fri, 23 Sep 2016 21:55:24 +0000
Message-ID: <18895.c249311870@nixpkgs.nixlore.dev>
In-Reply-To: <18895@nixpkgs.nixlore.dev>
References: <18895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18895#issuecomment-249311870
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround should be to `export hardeningDisable=pic`
