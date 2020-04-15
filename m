From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tig: fix tig-completion's dependency on __git_complete
Date: Wed, 15 Apr 2020 20:26:54 +0000
Message-ID: <85218.c614262811@nixpkgs.nixlore.dev>
In-Reply-To: <85218@nixpkgs.nixlore.dev>
References: <85218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85218#issuecomment-614262811
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ohh thanks a lot! Since this issue also exists on `release-20.03` I backported your patch as a438aed5a6ceda6beaa998af1c67a38f4b4c3156.
