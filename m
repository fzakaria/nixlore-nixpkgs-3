From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unicode not displaying correctly in notmuch-bower-0.11
Date: Tue, 26 Nov 2019 02:01:19 +0000
Message-ID: <73896.c558424201@nixpkgs.nixlore.dev>
In-Reply-To: <73896@nixpkgs.nixlore.dev>
References: <73896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73896#issuecomment-558424201
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting LOCALE_ARCHIVE to the system's locale archive path makes this problem go away:

`LOCALE_ARCHIVE=/usr/lib64/locale/locale-archive bower`
