From: "zefhemel" <zefhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrade node.js 0.8 -> 0.10, fix Mac build
Date: Fri, 24 May 2013 12:41:30 +0000
Message-ID: <558.c18402430@nixpkgs.nixlore.dev>
In-Reply-To: <558@nixpkgs.nixlore.dev>
References: <558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558#issuecomment-18402430
X-GitHub-Login: zefhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, that's also fine :)

The thing that's required to make it work on darwin is to add /usr/bin and /usr/sbin to the PATH (hacky, I know, but that's how the previous version worked also, except it didn't include /usr/sbin).
