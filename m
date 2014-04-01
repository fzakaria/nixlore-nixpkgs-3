From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: properly fix permissions issue by in postStart
Date: Tue, 01 Apr 2014 01:04:34 +0000
Message-ID: <2081.c39160676@nixpkgs.nixlore.dev>
In-Reply-To: <2081@nixpkgs.nixlore.dev>
References: <2081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2081#issuecomment-39160676
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So can we close this and #2058 in favor of a solution without `ExecStartPre` that uses a `serviceDirectories` option or some such?
