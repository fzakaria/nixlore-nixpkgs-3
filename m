From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] travis: split build into matrix of 3
Date: Tue, 28 Jun 2016 06:22:21 +0000
Message-ID: <16563.c228959116@nixpkgs.nixlore.dev>
In-Reply-To: <16563@nixpkgs.nixlore.dev>
References: <16563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16563#issuecomment-228959116
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What surprises me is that in https://travis-ci.org/NixOS/nixpkgs/builds/140654568 the Darwin build worked fine, but in the subsequent ones it always fails, due to `payload['title']` apparently not having that key. Any idea what could be going on?

@madjar can you review this too?
