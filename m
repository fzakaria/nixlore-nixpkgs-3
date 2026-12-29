From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: systemd -> systemdLibs
Date: Tue, 29 Dec 2026 20:19:40 +0000
Message-ID: <609066.r6550882523@nixpkgs.nixlore.dev>
In-Reply-To: <609066@nixpkgs.nixlore.dev>
References: <609066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609066#pullrequestreview-6550882523
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm. systemd support should only be for socket and notify, e.g. no binaries needed.

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
