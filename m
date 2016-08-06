From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: WWWCurl: fix CURL_DID_MEMORY_FUNC_TYPEDEFS build error
Date: Sat, 06 Aug 2016 11:53:43 +0000
Message-ID: <17548.c238019752@nixpkgs.nixlore.dev>
In-Reply-To: <17548@nixpkgs.nixlore.dev>
References: <17548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17548#issuecomment-238019752
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The curl update https://github.com/NixOS/nixpkgs/pull/17152 was reverted because of this issue on master. I pushed this to staging https://github.com/NixOS/nixpkgs/commit/ea67c9ce1c33c4b76691379169c8996a39fcffa0
