From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 0.9.0 -> 0.10.0, support for Darwin
Date: Tue, 25 Oct 2016 12:21:18 +0000
Message-ID: <19821.c256019193@nixpkgs.nixlore.dev>
In-Reply-To: <19821@nixpkgs.nixlore.dev>
References: <19821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19821#issuecomment-256019193
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jhhuh if you can rebase against my branch that @FRidh already merged this should be fine. I think you can update `platforms   = platforms.linux` to include darwin as well. I can't test darwin so if it breaks I'll refer to you.
