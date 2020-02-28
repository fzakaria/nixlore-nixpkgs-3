From: "flyfloh" <flyfloh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airsonic: fix virtualHost option
Date: Fri, 28 Feb 2020 18:36:34 +0000
Message-ID: <78129.c592666428@nixpkgs.nixlore.dev>
In-Reply-To: <78129@nixpkgs.nixlore.dev>
References: <78129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78129#issuecomment-592666428
X-GitHub-Login: flyfloh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't reproduce the breakage when using `recommendedProxySettings` when trying to investigate this further just now. Since everything works with that setting now I have updated this PR to use it.
