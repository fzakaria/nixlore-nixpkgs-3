From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust2: fix build
Date: Thu, 10 Mar 2016 14:42:30 +0000
Message-ID: <13815.c194878904@nixpkgs.nixlore.dev>
In-Reply-To: <13815@nixpkgs.nixlore.dev>
References: <13815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13815#issuecomment-194878904
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to export the LLVM version as a passtrough and then use `llvm.version` as a form of detection ?

The change seems LGTM otherwise.
