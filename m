From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: init at 3.5
Date: Fri, 30 Aug 2019 15:58:05 +0000
Message-ID: <67759.r282117794@nixpkgs.nixlore.dev>
In-Reply-To: <67759@nixpkgs.nixlore.dev>
References: <67759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67759#pullrequestreview-282117794
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with nix-review and both binaries run.
It gives a lot of errors of the form
```
qt.glx: qglx_findConfig: Failed to finding matching FBConfig (8 8 8 0)
```
I don't know if these are a problem. Might be more to do with setup of qt apps on my laptop

Reviewed-by: alexarice <alexarice@users.noreply.github.com>
