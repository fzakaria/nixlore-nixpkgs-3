From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build all derivations on Linux, unless specified otherwise
Date: Mon, 28 Nov 2016 18:13:39 +0000
Message-ID: <19990.c263348172@nixpkgs.nixlore.dev>
In-Reply-To: <19990@nixpkgs.nixlore.dev>
References: <19990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19990#issuecomment-263348172
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

862 new jobs but > 14k queued jobs. It would be nicer to base this on a more recent master to avoid that. (It would also actually prepare binaries useful after the merge.)
