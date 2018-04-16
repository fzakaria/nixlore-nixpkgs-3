From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix clblas and libgpuarray on darwin
Date: Mon, 16 Apr 2018 16:10:29 +0000
Message-ID: <38971.c381660090@nixpkgs.nixlore.dev>
In-Reply-To: <38971@nixpkgs.nixlore.dev>
References: <38971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38971#issuecomment-381660090
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92: The ofBorg builds timed out, because of an unrelated Cython rebuild. I just rebased locally on upstream/master and could get cython from cache.nixos.org. Would a new "ofBorg build" pick up the now cached cython or do I need to force-push the rebase?
