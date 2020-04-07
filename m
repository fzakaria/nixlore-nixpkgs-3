From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shortwave: init at 1.0.1
Date: Tue, 07 Apr 2020 00:44:58 +0000
Message-ID: <83163.c610109981@nixpkgs.nixlore.dev>
In-Reply-To: <83163@nixpkgs.nixlore.dev>
References: <83163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83163#issuecomment-610109981
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the test! I just force pushed a new commit that moves `glib` from `buildInputs` to `nativeBuildInputs`. This seems to resolve the issue.
