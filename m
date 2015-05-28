From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate: option includeStore
Date: Thu, 28 May 2015 13:09:42 +0000
Message-ID: <8036.c106304995@nixpkgs.nixlore.dev>
In-Reply-To: <8036@nixpkgs.nixlore.dev>
References: <8036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8036#issuecomment-106304995
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I defined the option `locate.includeStore = false` in my config already, so it didn’t eval the default value.
