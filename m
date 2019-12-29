From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Sun, 29 Dec 2019 17:32:47 +0000
Message-ID: <75798.r336967287@nixpkgs.nixlore.dev>
In-Reply-To: <75798@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#pullrequestreview-336967287
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some comments on `woff2` patches. In general, we are looking to upstream all patches to reduce maintenance burden. This should apply to pkgsStatic even more because it's not widely used at the moment.
