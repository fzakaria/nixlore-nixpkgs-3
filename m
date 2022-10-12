From: "bronson" <bronson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: rebuild does not change adminpass
Date: Wed, 12 Oct 2022 19:54:09 +0000
Message-ID: <84256.c1276665068@nixpkgs.nixlore.dev>
In-Reply-To: <84256@nixpkgs.nixlore.dev>
References: <84256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84256#issuecomment-1276665068
X-GitHub-Login: bronson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this. I like the suggested resolution: change the config name to `initialAdminPassFile` and refer users to `occ` if they want to change it in the future. That seems entirely reasonable to me.

I'd bang together a patch if there's a committer interested in applying it.

The SSO server option would be a fairly complex solution for a minor problem, wouldn't it?
