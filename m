From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive-new: build of trivial packageset fails
Date: Tue, 08 Mar 2016 19:14:55 +0000
Message-ID: <13764.c193923890@nixpkgs.nixlore.dev>
In-Reply-To: <13764@nixpkgs.nixlore.dev>
References: <13764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13764#issuecomment-193923890
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mean it’s missing a few dependencies and so the build fails? Can we include those dependencies manually if CTAN doesn’t provide them?
