From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcap_progs: fix bash path
Date: Tue, 03 Feb 2015 09:00:49 +0000
Message-ID: <6109.c72615633@nixpkgs.nixlore.dev>
In-Reply-To: <6109@nixpkgs.nixlore.dev>
References: <6109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6109#issuecomment-72615633
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/var/run/current-system` should never appear in packages. The correct patch is to search bash in PATH.
