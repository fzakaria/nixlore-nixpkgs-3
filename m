From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: enable vaapi/hw-accel
Date: Mon, 18 Mar 2019 07:48:06 +0000
Message-ID: <57837.c473803370@nixpkgs.nixlore.dev>
In-Reply-To: <57837@nixpkgs.nixlore.dev>
References: <57837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57837#issuecomment-473803370
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does make maintenance both easier and harder (more branches), in a way, but it reduces the potential for having multiple discussions going on in a single issue thread and most importantly, it separates the PR's life cycles, so an issue with one feature won't hold up progress / merging of the other.

In any case, your version of vaapi seems to address all the open issues in #56973, whereas progress on that ticket seems to have stalled, so I'm willing to merge this, but will wait a bit for feedback ..
