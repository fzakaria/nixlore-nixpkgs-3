From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: fix tests on some machines
Date: Tue, 07 May 2019 18:33:48 +0000
Message-ID: <61059.c490204769@nixpkgs.nixlore.dev>
In-Reply-To: <61059@nixpkgs.nixlore.dev>
References: <61059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61059#issuecomment-490204769
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR seems to fix the problem in practice, so I'd rather just merge this as is and only disable/limit parallel building if we actually observe build failures.
