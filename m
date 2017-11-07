From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] users-groups module: use `buildEnv` in per-user profiles
Date: Tue, 07 Nov 2017 14:15:37 +0000
Message-ID: <31283.r74760478@nixpkgs.nixlore.dev>
In-Reply-To: <31283@nixpkgs.nixlore.dev>
References: <31283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31283#pullrequestreview-74760478
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: for changing to `buildEnv` if that's the right way to do it (but it would be nice to keep the user's name in the derivation's name). I'm indifferent about the change of the path within /etc. I don't like changing LOGNAME to USER, because the former is defined by POSIX (though, I know we don't care in nixpkgs).
