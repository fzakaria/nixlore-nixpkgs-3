From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IndexDB still broken on Firefox 71
Date: Mon, 06 Jan 2020 10:55:29 +0000
Message-ID: <76899.c571095562@nixpkgs.nixlore.dev>
In-Reply-To: <76899@nixpkgs.nixlore.dev>
References: <76899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76899#issuecomment-571095562
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir I am not sure what to test here. The patch @dali99 applied to nixpkgs is the one you had send me before, which didn‘t help.

If this is fixed in firefox 72 I am okay with waiting. Of course the workaround @thoferon could just work because the bin release does not have the same gcc problems.
