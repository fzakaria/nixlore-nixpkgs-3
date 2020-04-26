From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding a host to the `serverAliases` does not cause a refetch of the let's encrypt certificate.
Date: Sun, 26 Apr 2020 13:34:01 +0000
Message-ID: <85437.c619550541@nixpkgs.nixlore.dev>
In-Reply-To: <85437@nixpkgs.nixlore.dev>
References: <85437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85437#issuecomment-619550541
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, can confirm this after a quick test — I added a server alias without setting appropriate DNS records and the cert service didn't fail.
