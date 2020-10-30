From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-tweak: init at 20.10.0
Date: Fri, 30 Oct 2020 10:02:54 +0000
Message-ID: <85955.c719460133@nixpkgs.nixlore.dev>
In-Reply-To: <85955@nixpkgs.nixlore.dev>
References: <85955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85955#issuecomment-719460133
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@luc65r if you're testing on mate than usually the required files are provided via env variables inherited from the session, if you're testing on non-mate that's no longer the case so they're missing
