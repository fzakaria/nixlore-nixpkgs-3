From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: Include system cups libraries
Date: Tue, 29 Nov 2016 20:07:07 +0000
Message-ID: <20352.c263683407@nixpkgs.nixlore.dev>
In-Reply-To: <20352@nixpkgs.nixlore.dev>
References: <20352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20352#issuecomment-263683407
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone have any more thoughts on this? This actually blocks my [qt5 PR](https://github.com/NixOS/nixpkgs/pull/20455). I know linking system libs isn't ideal, but this was the quickest reasonable solution we could come up with on IRC when it came up.
