From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Package Apache Aurora
Date: Wed, 03 Jun 2015 13:35:56 +0000
Message-ID: <8043.c108415839@nixpkgs.nixlore.dev>
In-Reply-To: <8043@nixpkgs.nixlore.dev>
References: <8043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8043#issuecomment-108415839
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is now ready. The build failure is due to memory issues. Mesos needs at least 4G RAM to build. I ran into this same error when I initially tried to build on a 2G Linode. It builds fine locally.
