From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rst2html5: init at 1.9.3
Date: Sun, 30 Apr 2017 08:25:08 +0000
Message-ID: <21017.c298218909@nixpkgs.nixlore.dev>
In-Reply-To: <21017@nixpkgs.nixlore.dev>
References: <21017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21017#issuecomment-298218909
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There always is; but the build failure seems genuine: you have the file already, so the fetch failure cannot be seen locally without removing it first. Travis hits a 404.
