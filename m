From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl3: fix build against recent openssl
Date: Fri, 25 Mar 2016 12:51:35 +0000
Message-ID: <14196.c201267754@nixpkgs.nixlore.dev>
In-Reply-To: <14196@nixpkgs.nixlore.dev>
References: <14196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14196#issuecomment-201267754
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that there is only one package in Nixpkgs that uses `curl3`, maybe it's better to fix _that_ package to use a modern curl?
