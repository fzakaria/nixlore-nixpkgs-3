From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gcc8: init at 8.1.0
Date: Wed, 02 May 2018 20:00:55 +0000
Message-ID: <39866.c386102379@nixpkgs.nixlore.dev>
In-Reply-To: <39866@nixpkgs.nixlore.dev>
References: <39866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39866#issuecomment-386102379
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill The `drop-self-test` patch _was_ available in 7.3.0 (https://git.busybox.net/buildroot/plain/package/gcc/7.3.0), so I don't we should remove that yet (unless it was somehow confirmed by the GCC dev team that it won't be needed)
