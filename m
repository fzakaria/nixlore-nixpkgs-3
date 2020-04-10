From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bigbluebutton: init at 2.2.2
Date: Fri, 10 Apr 2020 15:56:29 +0000
Message-ID: <83072.c612093701@nixpkgs.nixlore.dev>
In-Reply-To: <83072@nixpkgs.nixlore.dev>
References: <83072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83072#issuecomment-612093701
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, [this](https://gist.github.com/ajs124/98e2a86307d68078f8183eeed134b66f) is our current greenlight package, which uses (a version of) [dockerignored](https://github.com/helsinki-systems/dockerignored) to filter out some stuff, but you can probably get away without doing that.
We're still looking into packaging other parts of bbb.
