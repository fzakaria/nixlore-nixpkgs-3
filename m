From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift service tries to run even for DISPLAY-less users
Date: Thu, 25 May 2017 17:52:55 +0000
Message-ID: <17858.c304077063@nixpkgs.nixlore.dev>
In-Reply-To: <17858@nixpkgs.nixlore.dev>
References: <17858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17858#issuecomment-304077063
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened PR #26094 to possibly fix this issue until somebody finds out how we can use graphical-session.target.
