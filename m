From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dlang update
Date: Fri, 22 Feb 2019 01:51:09 +0000
Message-ID: <55998.r206567569@nixpkgs.nixlore.dev>
In-Reply-To: <55998@nixpkgs.nixlore.dev>
References: <55998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55998#pullrequestreview-206567569
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds on linux and darwin. `dmd -run` is broken on darwin on current master, so no regression here. This PR fixes dmd build on darwin and improves testing, so this is definitely an improvement.

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
