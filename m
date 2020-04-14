From: "thequux" <thequux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cmake paths patch 1/? (boost, aws-sdk-cpp)
Date: Tue, 14 Apr 2020 23:54:50 +0000
Message-ID: <85254.c613737925@nixpkgs.nixlore.dev>
In-Reply-To: <85254@nixpkgs.nixlore.dev>
References: <85254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85254#issuecomment-613737925
X-GitHub-Login: thequux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure. I'll send a patch for aws-sdk-cpp first thing tomorrow morning, but for boost, I need to first verify that we're actually giving bjam all of the correct paths at build time, rather than depending on the preFixup hook to move things into the correct output.
