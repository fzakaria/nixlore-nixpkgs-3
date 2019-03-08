From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why are there two attribute paths for yarn?
Date: Fri, 08 Mar 2019 06:22:16 +0000
Message-ID: <56038.c470819907@nixpkgs.nixlore.dev>
In-Reply-To: <56038@nixpkgs.nixlore.dev>
References: <56038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56038#issuecomment-470819907
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from the PR https://github.com/NixOS/nixpkgs/pull/21892 which introduced it:
> [...] this allows to install with any npm residuals, amen.

note also that yarn developers recommend against using npm to install it https://github.com/yarnpkg/website/issues/650
