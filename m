From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] mesos: Add package
Date: Wed, 06 Aug 2014 17:28:11 +0000
Message-ID: <3266.c51368014@nixpkgs.nixlore.dev>
In-Reply-To: <3266@nixpkgs.nixlore.dev>
References: <3266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3266#issuecomment-51368014
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tailhook I pointed maven at an empty directory/repo, ran the build outside of nix (causing maven to fetch the deps), and then just ran `ls -l` on the directory.
