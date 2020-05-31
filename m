From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vsftpd: listen on both address families
Date: Sun, 31 May 2020 14:33:57 +0000
Message-ID: <88887.c636479438@nixpkgs.nixlore.dev>
In-Reply-To: <88887@nixpkgs.nixlore.dev>
References: <88887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88887#issuecomment-636479438
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified this doesn't break IPv4-only by running `nixosTests.nat`.
