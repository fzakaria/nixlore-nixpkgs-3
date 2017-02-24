From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asterisk: use fetchsvn for vendored library
Date: Fri, 24 Feb 2017 03:10:00 +0000
Message-ID: <23124.c282191906@nixpkgs.nixlore.dev>
In-Reply-To: <23124@nixpkgs.nixlore.dev>
References: <23124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23124#issuecomment-282191906
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reviewing this @yorickvP. I've now based my changes around your externals thing. I had to update it to copy directories over and loosen up the permissions (can't compile with a directories of mode 555). Let me know if you need me to change anything.
