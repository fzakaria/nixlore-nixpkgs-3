From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update to chromium causes yellow boxes in the UI
Date: Sat, 01 Oct 2016 12:39:04 +0000
Message-ID: <17958.c250910352@nixpkgs.nixlore.dev>
In-Reply-To: <17958@nixpkgs.nixlore.dev>
References: <17958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17958#issuecomment-250910352
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting enough, I can't also reproduce this on a commit that had this problem for me earlier (https://github.com/NixOS/nixpkgs/commit/4dc1823e730a61d85961c17b6eda7f6d63c88ca5) when I just run Chromium from it. I suppose that something in NixOS has changed but I'm not sure.

EDIT: I haven't actually tried to switch to the old commit completely and see what happens there.
