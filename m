From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Stdenv depcheck
Date: Fri, 29 Aug 2014 20:13:46 +0000
Message-ID: <3783.c53924746@nixpkgs.nixlore.dev>
In-Reply-To: <3783@nixpkgs.nixlore.dev>
References: <3783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3783#issuecomment-53924746
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this is how it looks with the allowedRequisites.  If you still think that this is not small and maintainable enough, I can go ahead and change it to disallowRequisites bootstrapTools.  I prefer this current one, as this is more safe and prevents more mistakes.
