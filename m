From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bpython depends on which
Date: Wed, 13 Mar 2019 22:18:37 +0000
Message-ID: <56941.c472628233@nixpkgs.nixlore.dev>
In-Reply-To: <56941@nixpkgs.nixlore.dev>
References: <56941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56941#issuecomment-472628233
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, the whole point of bpython calling which is to make the dependency on xclip optional. It will hence *not* fail without it.
