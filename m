From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collectd: patch deprecated usage of readdir_r()
Date: Sun, 25 Sep 2016 17:52:48 +0000
Message-ID: <18956.c249435583@nixpkgs.nixlore.dev>
In-Reply-To: <18956@nixpkgs.nixlore.dev>
References: <18956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18956#issuecomment-249435583
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, must've accidentally tried building before removing `-Wno-error=deprecated-declarations`. The patch looks fine to me and builds without problems.
