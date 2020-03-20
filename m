From: "millerjason" <millerjason@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimacs: init at 2016-03-24
Date: Fri, 20 Mar 2020 13:19:58 +0000
Message-ID: <69130.c601696679@nixpkgs.nixlore.dev>
In-Reply-To: <69130@nixpkgs.nixlore.dev>
References: <69130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69130#issuecomment-601696679
X-GitHub-Login: millerjason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's not entirely clear to me yet is: Why does this need to wrap `vim`, why isn't the plugin sufficient?

Changing vim bindings to support modeless editing obviously will override some of the original vim behavior, so the wrapper script allows you to run `vim` to get classic behavior and `vimacs` to get modeless behavior.  If you did this as a package in your `vimrc` then you'd have to pick one or the other.
