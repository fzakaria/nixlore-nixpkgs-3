From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/weechat: add setuid wrapper for `screen' to ensure true multiuser capabilities
Date: Thu, 11 Oct 2018 12:32:06 +0000
Message-ID: <48131.c428937348@nixpkgs.nixlore.dev>
In-Reply-To: <48131@nixpkgs.nixlore.dev>
References: <48131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48131#issuecomment-428937348
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought screen was not maintained anymore.

do you have a source for that? I'm still seeing `screen` used fairly often.

IIRC the original weechat PR had a similar discussion, in the end I used to original change and implemented some minor improvements, so feel free to add `tmux` support :D

In this PR it's IMHO out of scope though.
