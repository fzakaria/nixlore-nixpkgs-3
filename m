From: "sgraf812" <sgraf812@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flex does not install libfl.{a,so}
Date: Tue, 22 May 2018 13:04:20 +0000
Message-ID: <40918.c390982007@nixpkgs.nixlore.dev>
In-Reply-To: <40918@nixpkgs.nixlore.dev>
References: <40918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40918#issuecomment-390982007
X-GitHub-Login: sgraf812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Indeed, I can `find` the libs. Is there a reason why they aren't visible (in `LIBRARY_PATH`, I presume), but stuff like `libc` is? `flex` is in `PATH`, after all.
