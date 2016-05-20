From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt libraries shouldn't end up in system-path
Date: Fri, 20 May 2016 00:38:20 +0000
Message-ID: <15498.c220489303@nixpkgs.nixlore.dev>
In-Reply-To: <15498@nixpkgs.nixlore.dev>
References: <15498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15498#issuecomment-220489303
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Qt makes no ABI compatibility guarantees between versions. Even minor versions. Even builds of the same version with different options. 

Oh, it's _that_ bad -- I've supposed that it could be solved with `5.5`, `5.4` etc separation, but it sounds like the things are way worse.

I think the only other input method that we support and that may require a separate plugin then (I'm not sure) is Fcitx (see table in https://github.com/NixOS/nixpkgs/pull/11254). If we can save its support, then it's okay I think.
