From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unrpa: init at 2.3.0
Date: Tue, 12 May 2020 19:52:47 +0000
Message-ID: <87677.c627557781@nixpkgs.nixlore.dev>
In-Reply-To: <87677@nixpkgs.nixlore.dev>
References: <87677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87677#issuecomment-627557781
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this documented anywhere? [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) says it should be `pkg-name`.

If it was a top-level attribute, these two things are the same. However, this exists on the python package set, which is slightly different.

I agree that the wording isn't super explicit about what this means
