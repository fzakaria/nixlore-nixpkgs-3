From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-utils: fix dependency on gnused in $PATH
Date: Sat, 16 Jul 2016 16:24:55 +0000
Message-ID: <15737.c233138184@nixpkgs.nixlore.dev>
In-Reply-To: <15737@nixpkgs.nixlore.dev>
References: <15737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15737#issuecomment-233138184
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have created another PR (#17015) to update cloud-utils to 0.29, where I remove the old patch and substitute the proper awk and sed paths to the growpart script.

I have verified the execution of `growpart` at ~okeanos, a cloud service for the Greek Research and Academic Community, by explicitly installing the cloud-utils package.
