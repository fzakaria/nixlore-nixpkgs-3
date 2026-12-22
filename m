From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Tue, 22 Dec 2026 07:14:17 +0000
Message-ID: <555814.c7940952070@nixpkgs.nixlore.dev>
In-Reply-To: <555814@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#issuecomment-7940952070
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222071417._yThK5hWxcvIFp4ikLiOY15Ny9o_v1OsQCxzLg4yBvY@z>

The latest rebase undoes several improvements from the 0.1.17 bump and introduces regressions on both Linux and Darwin. Some issues raised in the first review are also still present, including conflicts when installing both packages

Given how much of the implementation needs to be reworked, I don't think another round of review is worthwhile

Closing in favour of #605884, where I've credited you as co-author

Thanks for the work, feel free to review the new PR
