From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: add generic builder and kops stable versions
Date: Mon, 12 Aug 2019 17:42:04 +0000
Message-ID: <66496.c520523460@nixpkgs.nixlore.dev>
In-Reply-To: <66496@nixpkgs.nixlore.dev>
References: <66496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66496#issuecomment-520523460
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifics I'd like feedback on:
1. Which versions do we want to hardcode? https://github.com/kubernetes/kops/blob/master/channels/stable seems a good source to me
2. Do we like `mkKubernetes`? (I certainly do)
3. How should I document this? Should I document `mkKops` while I'm at it?

Thanks!
