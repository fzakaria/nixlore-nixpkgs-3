From: "zakkor" <zakkor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upwork: init at 5.3.3-883
Date: Thu, 16 Apr 2020 21:37:17 +0000
Message-ID: <85396.c614909741@nixpkgs.nixlore.dev>
In-Reply-To: <85396@nixpkgs.nixlore.dev>
References: <85396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85396#issuecomment-614909741
X-GitHub-Login: zakkor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've implemented all your suggestions and used `makeWrapper` directly to create `/bin/upwork` as a workaround for the symlink issue.
(I've also updated the .desktop file to point to the new `/bin/upwork` wrapper so everything works correctly)
