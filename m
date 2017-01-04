From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python tix module
Date: Wed, 04 Jan 2017 19:45:13 +0000
Message-ID: <21643.r15183437@nixpkgs.nixlore.dev>
In-Reply-To: <21643@nixpkgs.nixlore.dev>
References: <21643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21643#pullrequestreview-15183437
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> (Note that I just saw it also links to the Python interpreter from pythonFull which is a bit of a problem.)

This has been fixed now in https://github.com/NixOS/nixpkgs/commit/e276f590200e03b6e733c4e680ba2d835e37cd56

@symphorien This PR looks good to me as it is. Unfortunately `tix` won't work yet with `python.withPackages(ps: [ps.tkinter])`. Even so I think this can go in now.

Reviewed-by: FRidh <FRidh@users.noreply.github.com>
