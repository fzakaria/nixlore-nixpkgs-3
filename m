From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: 5.5.0.1 -> 8.10.76.2
Date: Thu, 02 Nov 2017 14:27:31 +0000
Message-ID: <31129.c341438417@nixpkgs.nixlore.dev>
In-Reply-To: <31129@nixpkgs.nixlore.dev>
References: <31129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31129#issuecomment-341438417
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. We do not merge to stable without first merging to master.
2. We do not upgrade stable without good reason. Why do you want it upgraded? Skype 5 seems to work fine.
3. Currently skypeforlinux 8 will require a lot of effort to maintain because they delete old minor versions as soon as they release new ones, and they change 8 much more often than 5.
