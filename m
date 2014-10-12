From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: add plugins
Date: Sun, 12 Oct 2014 15:29:44 +0000
Message-ID: <4499.c58804852@nixpkgs.nixlore.dev>
In-Reply-To: <4499@nixpkgs.nixlore.dev>
References: <4499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4499#issuecomment-58804852
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you add `path = "YouCompleteMe";`? YouCompleteMe seems to work fine without it. (At least on my system.)

Git commit ids don't work well as a version numbers. Can you replace it with "commit date" or "commit date + git commit id" as version?
