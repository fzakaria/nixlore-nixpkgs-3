From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl/fetchzip fails based on file extension?
Date: Wed, 24 Apr 2019 15:04:02 +0000
Message-ID: <60157.c486280857@nixpkgs.nixlore.dev>
In-Reply-To: <60157@nixpkgs.nixlore.dev>
References: <60157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60157#issuecomment-486280857
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO: how is the `name` argument of `fetchzip` even used, and how is it expected to be used?
It only seems to get passed through to fetchurl.
