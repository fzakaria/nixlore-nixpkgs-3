From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Our current (after-staging-merge) lacks CC environment variable for the gcc variety
Date: Mon, 24 Nov 2014 22:00:24 +0000
Message-ID: <4997.c64272765@nixpkgs.nixlore.dev>
In-Reply-To: <4997@nixpkgs.nixlore.dev>
References: <4997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4997#issuecomment-64272765
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoopsie, I didn't think of darwin (thanks for the reference)... I just pushed a build fix for sloccount,  ba117a96ad212e92837592b1cd66e643243111ca. I guess it needs a darwin-fix too.
