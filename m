From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reredirect: init at 0.2
Date: Tue, 03 Sep 2019 20:26:26 +0000
Message-ID: <62868.c527625427@nixpkgs.nixlore.dev>
In-Reply-To: <62868@nixpkgs.nixlore.dev>
References: <62868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62868#issuecomment-527625427
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`relink` is a convenience script that calls `reredirect`. I could add a `substituteInPlace` in `postFixup` to turn the call into an absolute path. Is this commonly done for other packages that provide scripts?
