From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils: cp does not support xattrs
Date: Wed, 04 Jan 2017 22:25:24 +0000
Message-ID: <21649.c270504950@nixpkgs.nixlore.dev>
In-Reply-To: <21649@nixpkgs.nixlore.dev>
References: <21649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21649#issuecomment-270504950
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, as far as I can tell from the git logs, `acl` at least explicitly didn't propagate `attr`.
