From: "cko" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-adfs: 1.19.1 -> 1.20.0; fix build
Date: Thu, 12 Dec 2019 16:15:15 +0000
Message-ID: <75536.c565075189@nixpkgs.nixlore.dev>
In-Reply-To: <75536@nixpkgs.nixlore.dev>
References: <75536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75536#issuecomment-565075189
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I fixed the commit message. I think the failing builds for Python  2.7 can be ignored as it will be EOL at the end of the year anyway - they relate to dependency versions not matching.
