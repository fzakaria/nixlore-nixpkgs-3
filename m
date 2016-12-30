From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmd: init at 0.0.0
Date: Fri, 30 Dec 2016 16:06:56 +0000
Message-ID: <21503.c269788513@nixpkgs.nixlore.dev>
In-Reply-To: <21503@nixpkgs.nixlore.dev>
References: <21503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21503#issuecomment-269788513
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a strong preference for using source archives that can be fetched with `fetchurl`; as the manual points out, it is the only one which supports caching. A user who wishes to replace `src` with a more recent set of sources can do so via the various override mechanisms.
