From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcsh: test suite failure
Date: Tue, 15 Aug 2017 11:47:20 +0000
Message-ID: <27134.c322446174@nixpkgs.nixlore.dev>
In-Reply-To: <27134@nixpkgs.nixlore.dev>
References: <27134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27134#issuecomment-322446174
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PierreR Sorry, I didn't realize the patch was needed on the stable branch. The update that broke vcsh would seem to violate our stable branch policy. I will backport the patch ASAP.
