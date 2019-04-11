From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: kernel: Add kernels with rt patchset
Date: Thu, 11 Apr 2019 08:47:47 +0000
Message-ID: <59268.c482026393@nixpkgs.nixlore.dev>
In-Reply-To: <59268@nixpkgs.nixlore.dev>
References: <59268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59268#issuecomment-482026393
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added them because the musnix project is using them. If we conclude to not add these, I'd be fine with that, we should (at least IMHO) somewhere add a note that 

1. we do not have -rt kernels because musnix has them
2. maybe note why we do not have them (too few users and too much of an effort...?)
