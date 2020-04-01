From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zpool-trim.service: Enable choosing pools
Date: Wed, 01 Apr 2020 15:21:06 +0000
Message-ID: <73322.c607313555@nixpkgs.nixlore.dev>
In-Reply-To: <73322@nixpkgs.nixlore.dev>
References: <73322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73322#issuecomment-607313555
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It no longer should break on errors. I also don't see how speed is a concern when this loop runs only once a week.
