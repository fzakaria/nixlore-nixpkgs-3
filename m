From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Patchwork
Date: Thu, 22 Feb 2018 13:22:38 +0000
Message-ID: <35334.c367678883@nixpkgs.nixlore.dev>
In-Reply-To: <35334@nixpkgs.nixlore.dev>
References: <35334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35334#issuecomment-367678883
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* electron update should probably be a separate commit
* ... That yarn.lock file is huge (4k+ lines).  Can it be fetched instead or something (without causing IFD problems)?
