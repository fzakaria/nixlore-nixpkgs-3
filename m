From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dd-agent: Excluding tracefs from disk checks
Date: Wed, 21 Mar 2018 02:11:28 +0000
Message-ID: <36335.c374816154@nixpkgs.nixlore.dev>
In-Reply-To: <36335@nixpkgs.nixlore.dev>
References: <36335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36335#issuecomment-374816154
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think the `excluded_filesystems` should be a config option, i'm getting similar errors for an FS i mounted under my $HOME, which isnt readable by datadog
