From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudatoolkit not able to build on recent versions of release-19.03 and master
Date: Wed, 20 Mar 2019 06:59:57 +0000
Message-ID: <57939.c474710480@nixpkgs.nixlore.dev>
In-Reply-To: <57939@nixpkgs.nixlore.dev>
References: <57939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57939#issuecomment-474710480
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was that cuda-gdb did not work before at all. The checks now only surface that there is an additional problem to the one that I fixed which is not visible on NixOS.
