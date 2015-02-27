From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add: wmutils-core
Date: Fri, 27 Feb 2015 12:38:10 +0000
Message-ID: <6585.c76388392@nixpkgs.nixlore.dev>
In-Reply-To: <6585@nixpkgs.nixlore.dev>
References: <6585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6585#issuecomment-76388392
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm interesting, the resulting dir is empty. Hope you tried this :) It should be `installFlags = [ "PREFIX=$(out)" ]`, my bad... shell escaping. Also I think that the PREFIX does little when doing make.
