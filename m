From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnome3.20: init at 3.20.0
Date: Thu, 19 May 2016 12:22:27 +0000
Message-ID: <14366.c220308251@nixpkgs.nixlore.dev>
In-Reply-To: <14366@nixpkgs.nixlore.dev>
References: <14366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14366#issuecomment-220308251
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please remember to "rebase" once in a while, so that changes introduced in GNOME 3.18 files, since this branch was started, are not lost. For instance, I had to re-apply ca717d0d654c11cc59622123251e79bb9ec7142d because it was lost during 3.16 -> 3.18.

EDIT: I took the liberty of updating the PR cover letter to include ca717d0d654c11cc59622123251e79bb9ec7142d to the list of changes from 3.18 that should be included.
