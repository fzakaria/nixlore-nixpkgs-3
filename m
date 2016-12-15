From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build subversion-1.9.4
Date: Thu, 15 Dec 2016 22:08:32 +0000
Message-ID: <21091.c267458730@nixpkgs.nixlore.dev>
In-Reply-To: <21091@nixpkgs.nixlore.dev>
References: <21091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21091#issuecomment-267458730
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we're not using a specific mirror it might be hard to change the order:
`url = "mirror://apache/subversion/${name}.tar.bz2";`

Would your issue be solved if we backport `1.9.5` to 16.09?
