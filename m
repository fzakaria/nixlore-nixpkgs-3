From: "ahiaao" <ahiaao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r19.03] pythonPackages.cherrypy: fix build
Date: Sun, 17 Nov 2019 05:50:50 +0000
Message-ID: <73432.c554715071@nixpkgs.nixlore.dev>
In-Reply-To: <73432@nixpkgs.nixlore.dev>
References: <73432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73432#issuecomment-554715071
X-GitHub-Login: ahiaao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The v17 version of cherrypy we have is still broken on 19.09 and master. There are several packages broken on 19.09 due to this. Master on the other hand I think has indirectly v17 disabled likely due to a phasing out of  python2 in preparation for it's 2020 EOL. **Edit**: Maybe not, but it isn't being built by hydra 

Both the patch on this PR and the one in d57d67e when ported fix release-19.09 (and likely master too if it was possible to build)
