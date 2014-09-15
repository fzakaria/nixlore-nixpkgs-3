From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add overrideDerivation to makeOverridable. Closes #4017
Date: Mon, 15 Sep 2014 16:17:21 +0000
Message-ID: <4033.c55614986@nixpkgs.nixlore.dev>
In-Reply-To: <4033@nixpkgs.nixlore.dev>
References: <4033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4033#issuecomment-55614986
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman, Why are you adding overrideDerivation to makeOverridable and not the other way around? My idea for fixing #4017 was to make it transparent for the user, so that he/she could still use overrideDerivation like before. But with this code overrideDerivation is not changed at all.
