From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rubyPackages: remove global v8 pinning
Date: Sun, 03 Nov 2019 11:44:36 +0000
Message-ID: <72419.c549128466@nixpkgs.nixlore.dev>
In-Reply-To: <72419@nixpkgs.nixlore.dev>
References: <72419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72419#issuecomment-549128466
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://rubygems.org/gems/therubyracer

Looking at the repo is doesn't seem maintained anymore. The last release was in January 2017.
Maybe we can drop it, especially since there are no projects in nixpkgs to exercise it. Users can provide their own gemConfig if they really want to keep using therubyracer in their project.
