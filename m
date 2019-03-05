From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove old Julia versions
Date: Tue, 05 Mar 2019 16:11:59 +0000
Message-ID: <51506.c469740973@nixpkgs.nixlore.dev>
In-Reply-To: <51506@nixpkgs.nixlore.dev>
References: <51506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51506#issuecomment-469740973
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Julia 0.6 is broken on master and release-19.03. This version is not supported by upstream anymore. Can it be removed? For everyone who still needs to run a legacy version can install it directly from the 18.09 channel.
(https://github.com/NixOS/nixpkgs/issues/56826)
