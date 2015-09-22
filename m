From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pylockfile: 0.9.1 -> 0.10.2
Date: Tue, 22 Sep 2015 19:31:29 +0000
Message-ID: <9553.c142393338@nixpkgs.nixlore.dev>
In-Reply-To: <9553@nixpkgs.nixlore.dev>
References: <9553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9553#issuecomment-142393338
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To address the comments here: this is a work-in-progress, and I removed the test comment because I intended to enable `doCheck` after #9549. However I was met with a nasty circular multi-dependency and have not had time to fix it. Requires adding older versions of some of the packages.
