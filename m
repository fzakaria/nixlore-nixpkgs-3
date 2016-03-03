From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make scala versions explicit
Date: Thu, 03 Mar 2016 20:38:56 +0000
Message-ID: <13622.c191952381@nixpkgs.nixlore.dev>
In-Reply-To: <13622@nixpkgs.nixlore.dev>
References: <13622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13622#issuecomment-191952381
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if I repeat someone but we usually keep several versions of the exact package only if another package needs exact that version.
Like `foo` needs `bar1.0` and there is also `bar2.0` that is used in all other pkgs. Then we will have `bar1.0` and `bar2.0` because we need `foo`. But if there are no pkgs that we want to support with exact version of `bar` then we delete the earliest version. Sorry if I'm wrong but I thing that is the policy.
