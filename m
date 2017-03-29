From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: add CUDA support
Date: Wed, 29 Mar 2017 14:32:35 +0000
Message-ID: <24443.c290108816@nixpkgs.nixlore.dev>
In-Reply-To: <24443@nixpkgs.nixlore.dev>
References: <24443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24443#issuecomment-290108816
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should be included in this too, no?

Probably. :wink:

I can't test CUDA, but all the changes are guarded behind `enableCuda`, so I don't imagine this could hurt.
