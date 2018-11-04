From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glusterfs service: Switch to simple unit instead of forking
Date: Sun, 04 Nov 2018 10:50:00 +0000
Message-ID: <49736.c435659395@nixpkgs.nixlore.dev>
In-Reply-To: <49736@nixpkgs.nixlore.dev>
References: <49736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49736#issuecomment-435659395
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The  current service was based on the one in the upstream repository.

But I'm completly fine if we change it for NixOS as I also don't like the complexity of pid files.
