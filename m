From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: pick upstream fix for Darwin, move to pname
Date: Fri, 03 May 2019 21:20:18 +0000
Message-ID: <60849.c489243411@nixpkgs.nixlore.dev>
In-Reply-To: <60849@nixpkgs.nixlore.dev>
References: <60849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60849#issuecomment-489243411
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's not, as it will cause a large rebuild again.

 Perhaps, but it might be necessary to make sure dependencies of lz4 aren't broken for other reasons.
