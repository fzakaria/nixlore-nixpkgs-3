From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amd-hybrid-graphics: fix race condition
Date: Mon, 26 Dec 2016 23:15:48 +0000
Message-ID: <21227.c269248181@nixpkgs.nixlore.dev>
In-Reply-To: <21227@nixpkgs.nixlore.dev>
References: <21227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21227#issuecomment-269248181
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed them because they hid the fact that it was failing, which made the actual problem less evident. I don't know why they were there.
