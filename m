From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: pms: init at 0.42
Date: Thu, 09 Jan 2020 21:32:07 +0000
Message-ID: <76188.c572766067@nixpkgs.nixlore.dev>
In-Reply-To: <76188@nixpkgs.nixlore.dev>
References: <76188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76188#issuecomment-572766067
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no `go.sum`?
That's weird.
You can also try `go mod init` and/or `go mod vendor`, but I'm quite sure `go.sum` should have been created.

Are you using the latest `master` commit? Do you see `go.mod` present(I see it's there on `master` https://github.com/ambientsound/pms/blob/master/go.mod)?
