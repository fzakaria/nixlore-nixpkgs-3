From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please add xf86-video-amdgpu
Date: Sun, 21 Aug 2016 14:21:01 +0000
Message-ID: <17682.c241260372@nixpkgs.nixlore.dev>
In-Reply-To: <17682@nixpkgs.nixlore.dev>
References: <17682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17682#issuecomment-241260372
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I think that if this option enables new GPUs we should enable it by default. radeon is our default driver anyway, so it should allow strictly more configurations (like yours), without breaking or changing anything for other people.
