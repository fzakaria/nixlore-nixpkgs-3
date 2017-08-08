From: "locdtm" <locdtm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: add per-peer routing table option
Date: Tue, 08 Aug 2017 10:08:26 +0000
Message-ID: <27939.c320912470@nixpkgs.nixlore.dev>
In-Reply-To: <27939@nixpkgs.nixlore.dev>
References: <27939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27939#issuecomment-320912470
X-GitHub-Login: locdtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[The Travis CI build](https://travis-ci.org/NixOS/nixpkgs/jobs/262044931) was aborted -- apparently, its log exceeded 4 MB. A brief skim reveals that e.g. `bash` is being built from source...
