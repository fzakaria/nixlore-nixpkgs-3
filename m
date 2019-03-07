From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmus: MPRIS is disabled
Date: Thu, 07 Mar 2019 01:40:41 +0000
Message-ID: <56813.c470348390@nixpkgs.nixlore.dev>
In-Reply-To: <56813@nixpkgs.nixlore.dev>
References: <56813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56813#issuecomment-470348390
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@callahad I've made the same mistake on nativeBuildInputs before and was told this:
> Dependencies that are run during build should go to nativeBuildInputs, runtime dependencies go to buildInputs
