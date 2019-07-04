From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth: wrap vspipe
Date: Thu, 04 Jul 2019 08:39:47 +0000
Message-ID: <63791.c508395397@nixpkgs.nixlore.dev>
In-Reply-To: <63791@nixpkgs.nixlore.dev>
References: <63791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63791#issuecomment-508395397
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I definitely plan to work more on this, see https://github.com/tadeokondrak/vs-overlay for my current progress on packaging plugins themselves, which I eventually would like to upstream (most) of into nixpkgs and add a withPlugins function. (although wrapping it as it in this PR is necessary either way)
