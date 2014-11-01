From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add buildCores option to nix
Date: Sat, 01 Nov 2014 16:20:40 +0000
Message-ID: <4750.c61373413@nixpkgs.nixlore.dev>
In-Reply-To: <4750@nixpkgs.nixlore.dev>
References: <4750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4750#issuecomment-61373413
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti We don't call build-max-jobs buildMaxJobs either, so I did this by analogy.
`cores` would be better though, wouldn't it?
