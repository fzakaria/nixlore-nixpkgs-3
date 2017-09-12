From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud-client: miscellaneous fixes
Date: Tue, 12 Sep 2017 05:45:45 +0000
Message-ID: <29256.r62025357@nixpkgs.nixlore.dev>
In-Reply-To: <29256@nixpkgs.nixlore.dev>
References: <29256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29256#pullrequestreview-62025357
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

"nextcloud-client: add optional inotify dependency"  -- it doesn't look optional to me. It looks like it will break if "inotify-tools = null". I'm fine with inotify being hard dependency on Linux, but wondering if this expression currently works on Darwin and that adding inotify will break that?
