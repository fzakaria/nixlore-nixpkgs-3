From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix many gstreamer packages on Darwin
Date: Sat, 04 May 2019 23:17:13 +0000
Message-ID: <60922.c489372716@nixpkgs.nixlore.dev>
In-Reply-To: <60922@nixpkgs.nixlore.dev>
References: <60922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60922#issuecomment-489372716
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amended to fix build of `gst-validate` on Darwin that upstream just made based on my issue reporting in IRC: https://gitlab.freedesktop.org/gstreamer/gst-devtools/merge_requests/95/diffs
