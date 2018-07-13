From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NFS tests are broken
Date: Fri, 13 Jul 2018 13:23:18 +0000
Message-ID: <43473.c404832139@nixpkgs.nixlore.dev>
In-Reply-To: <43473@nixpkgs.nixlore.dev>
References: <43473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43473#issuecomment-404832139
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't kill it, it's just the stage-1 (which is pid 1 at that point) exiting for some reason.
