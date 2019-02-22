From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shab: init at 1.0.0
Date: Fri, 22 Feb 2019 12:25:04 +0000
Message-ID: <56164.c466379558@nixpkgs.nixlore.dev>
In-Reply-To: <56164@nixpkgs.nixlore.dev>
References: <56164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56164#issuecomment-466379558
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm looks good now. There's just some typos left.
Out of curiosity: the `passthru`  exposes `render` and `renderText`. I guess you want to use  shab as a build tool in other derivations?
