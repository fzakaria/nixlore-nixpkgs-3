From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlive: 2019 -> 2019-final
Date: Sat, 14 Mar 2020 19:28:06 +0000
Message-ID: <82199.c599124780@nixpkgs.nixlore.dev>
In-Reply-To: <82199@nixpkgs.nixlore.dev>
References: <82199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82199#issuecomment-599124780
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. I am awaiting this very much.

Please merge this soon because:
  1) our current `nixpkgs` version of TexLive is something like a year old.
  2) over that - our `nixpkgs` version snapshotted a nasty bug in one of the main LeTeX packages: https://github.com/ho-tex/grffile/issues/1, which mangled path handling of files and so broke compatibility of exporting any inclusions in files between, as in my case - Emacs Org-mode and the modern Latex3 engine LuaTeX. That bug solved upstream long ago. I need to jump through too many hoops to work around that bug snapshotted.
