From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #54980 from danbst/etc-relative"
Date: Thu, 07 Mar 2019 00:22:10 +0000
Message-ID: <56507.c470331180@nixpkgs.nixlore.dev>
In-Reply-To: <56507@nixpkgs.nixlore.dev>
References: <56507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56507#issuecomment-470331180
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c figured this out. I had `origin` as https, after I changed it to ssh pushes work now. Probably https push won't work because 2FA is forced.
