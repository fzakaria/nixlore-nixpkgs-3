From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic: Refactor and fix SHA
Date: Mon, 16 Mar 2015 07:05:02 +0000
Message-ID: <6820.c81459863@nixpkgs.nixlore.dev>
In-Reply-To: <6820@nixpkgs.nixlore.dev>
References: <6820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6820#issuecomment-81459863
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchFromGitHub is implemented as a wrapper around fetchzip, so I don't think moving to fetchFromGitHub is going to improve anything. What changed in the archive?
