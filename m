From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] su.pam: Don't use xauth unless xserver is enabled
Date: Sat, 05 Apr 2014 19:37:42 +0000
Message-ID: <2121.c39648647@nixpkgs.nixlore.dev>
In-Reply-To: <2121@nixpkgs.nixlore.dev>
References: <2121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2121#issuecomment-39648647
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems wrong to me. Whether you want to forward X11 authentication is independent of whether you're running an X server (e.g. when logged in via SSH).
