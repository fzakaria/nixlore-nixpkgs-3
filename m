From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Standalone flashplayers
Date: Sun, 24 Jan 2016 16:00:59 +0000
Message-ID: <12577.c174311695@nixpkgs.nixlore.dev>
In-Reply-To: <12577@nixpkgs.nixlore.dev>
References: <12577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12577#issuecomment-174311695
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar, I updated the expressions according to your comments. The problem I encounter is the standalone and debugger versions fails to run. This looks like they were patched as 64bit executables, though there are explicitly built as i686 packages.

Upd: fixed this.
