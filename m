From: "rybern" <rybern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pomegranate: 0.8.0 -> 0.8.1
Date: Thu, 02 Nov 2017 04:27:45 +0000
Message-ID: <31103.c341314672@nixpkgs.nixlore.dev>
In-Reply-To: <31103@nixpkgs.nixlore.dev>
References: <31103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31103#issuecomment-341314672
X-GitHub-Login: rybern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@disassembler Good catch, I wasn't testing Python 3. But that appears to be a problem with python3Packages.joblib. In the mean time I could restrict this package to 2.7.. what's the right way to do that?
