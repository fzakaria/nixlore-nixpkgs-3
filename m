From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] mate: update to version 1.24.0
Date: Fri, 14 Feb 2020 14:14:18 +0000
Message-ID: <79939.c586305510@nixpkgs.nixlore.dev>
In-Reply-To: <79939@nixpkgs.nixlore.dev>
References: <79939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79939#issuecomment-586305510
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's another important news item.
> 
> ```
> i18n: All applications have been migrated from intltools to gettext.
> ```
> 
> You need to remove `intiltool` for `gettext` in every expression.

Done.
