From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Init: statik, Update: easyjson, quicktemplate, nodePackages: meguca, meguca, hydron
Date: Sat, 23 Mar 2019 16:20:50 +0000
Message-ID: <57527.r218044982@nixpkgs.nixlore.dev>
In-Reply-To: <57527@nixpkgs.nixlore.dev>
References: <57527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57527#pullrequestreview-218044982
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The introduced videoPaths options appear to rather ad-hoc to me. If we go with this approach, we are agreeing that any modification to the contents of ${cfg.dataDir}/www would require a separate option to be made.
