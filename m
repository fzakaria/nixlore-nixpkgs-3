From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorch-1.1.0
Date: Wed, 17 Jul 2019 23:38:49 +0000
Message-ID: <63073.c512607885@nixpkgs.nixlore.dev>
In-Reply-To: <63073@nixpkgs.nixlore.dev>
References: <63073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63073#issuecomment-512607885
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stites glad to hear of the progress :). Let me know when you submit the pull request--I'm happy to put another pair of eyes on multi-gpu and FBGEMM (do you clone sub-sub-dependencies like amsjit due to #61820?). Also, for magma, did you try my version of 2.5 here: https://github.com/NixOS/nixpkgs/pull/61347/files ?
