From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cmake paths patch 1/? (boost, aws-sdk-cpp)
Date: Tue, 14 Apr 2020 23:46:22 +0000
Message-ID: <85254.c613735582@nixpkgs.nixlore.dev>
In-Reply-To: <85254@nixpkgs.nixlore.dev>
References: <85254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85254#issuecomment-613735582
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thequux Could you please do that? The reason for upstreaming patches (especially bigger ones like the one you add to `aws-sdk-cpp`) is so that we don't take extra effort to maintain them in the future, plus we get them looked at by the upstream authors, and one other thing is that we can then use `fetchpatch` to fetch them from an url instead of piling them in git history. For the boost one, it would be preferred to at least file an upstream bug.
