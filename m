From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeconnect: Mounting phone's filesystem relies on `sshfs`
Date: Tue, 30 Aug 2022 01:49:15 +0000
Message-ID: <33442.c1231047615@nixpkgs.nixlore.dev>
In-Reply-To: <33442@nixpkgs.nixlore.dev>
References: <33442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33442#issuecomment-1231047615
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module does now wrap sshfs, so this can be closed.
