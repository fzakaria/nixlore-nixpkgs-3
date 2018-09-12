From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.09 Zero Hydra Failures
Date: Wed, 12 Sep 2018 19:54:19 +0000
Message-ID: <45960.c420776202@nixpkgs.nixlore.dev>
In-Reply-To: <45960@nixpkgs.nixlore.dev>
References: <45960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45960#issuecomment-420776202
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Some good improvements compared to the previous report!

 * https://gist.github.com/samueldr/8092825a48cc7d74997edb919f51026d

 * * *

NOTE: my misunderstanding of a hydra feature may skew or break dependency failures. (Restarted jobs, such as `happy` could still show up as a cached failure.) Next reports will either omit the section or work from another data source.
