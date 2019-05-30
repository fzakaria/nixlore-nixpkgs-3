From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flexget: Could not find a version that satisfies the requirement zxcvbn-python (from FlexGet==2.20.22) (from versions: )
Date: Thu, 30 May 2019 12:42:56 +0000
Message-ID: <62110.c497316147@nixpkgs.nixlore.dev>
In-Reply-To: <62110@nixpkgs.nixlore.dev>
References: <62110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62110#issuecomment-497316147
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this happened because [`zxcvbn-python` was renamed to `zxcvbn`](https://github.com/dwolfhub/zxcvbn-python/pull/30) , and landed in nixpkgs in the [recent update](https://github.com/NixOS/nixpkgs/pull/61679).
I'm going to make a PR for this
