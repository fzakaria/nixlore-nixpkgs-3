From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add BAP to nixpkgs
Date: Tue, 04 Apr 2017 16:39:58 +0000
Message-ID: <24586.c291559028@nixpkgs.nixlore.dev>
In-Reply-To: <24586@nixpkgs.nixlore.dev>
References: <24586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24586#issuecomment-291559028
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Your changes to bap break its [correctness](https://hydra.maurer.codes/build/12/nixlog/1)
I can fix the indentation if you want, but those environment variables need to be set during `make install` or it does the wrong thing.
