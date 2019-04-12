From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomb: remove gpg symlink
Date: Fri, 12 Apr 2019 09:13:06 +0000
Message-ID: <57946.c482501071@nixpkgs.nixlore.dev>
In-Reply-To: <57946@nixpkgs.nixlore.dev>
References: <57946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57946#issuecomment-482501071
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke evaluation of the `tomb` package on my Hydra and locally. Removing the `doInstallCheck` fixed it, and restored full functionality.

I have no idea how you managed to fix #57986 for yourself, but the issue seems to persist.
