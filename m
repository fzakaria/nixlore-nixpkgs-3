From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eksctl: init at 0.1.35
Date: Thu, 13 Jun 2019 05:19:26 +0000
Message-ID: <63041.c501552421@nixpkgs.nixlore.dev>
In-Reply-To: <63041@nixpkgs.nixlore.dev>
References: <63041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63041#issuecomment-501552421
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `-w` turns off DWARF debugging information.
The `-s` turns off generation of the Go symbol table.

Take a look at this file: https://github.com/weaveworks/eksctl/blob/master/.goreleaser.yml
