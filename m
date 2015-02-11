From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitorious: add helper
Date: Wed, 11 Feb 2015 13:40:24 +0000
Message-ID: <6294.c73881980@nixpkgs.nixlore.dev>
In-Reply-To: <6294@nixpkgs.nixlore.dev>
References: <6294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6294#issuecomment-73881980
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly calling fetchFromGitHub from fetchFromGitorious is so weird that I'd rather rewrite the implementation. It's so little that it really doesn't need this change. Just call fetchzip like fetchFromGitHub does.
