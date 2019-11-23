From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP KDE5: fix breakage due to set -u changes
Date: Sat, 23 Nov 2019 18:02:42 +0000
Message-ID: <73756.c557819634@nixpkgs.nixlore.dev>
In-Reply-To: <73756@nixpkgs.nixlore.dev>
References: <73756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73756#issuecomment-557819634
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git bisect points to 13bab298fc1ad49db5449b262125d25d849bc90e, perhaps the `hookName` should be properly escaped. Though I do not see how it is not a syntax error.
