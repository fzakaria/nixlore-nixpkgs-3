From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add overrideDerivation to makeOverridable. Closes #4017
Date: Mon, 15 Sep 2014 16:24:01 +0000
Message-ID: <4033.c55616063@nixpkgs.nixlore.dev>
In-Reply-To: <4033@nixpkgs.nixlore.dev>
References: <4033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4033#issuecomment-55616063
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor the point is exactly to not use overrideDerivation like before, but use `package.overrideDerivation`. overrideDerivation is fine as it is, it only has to override the derivation. Instead `package.overrideDerivation` refers to a derivation returned to by a function.
