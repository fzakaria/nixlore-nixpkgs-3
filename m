From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] NixOS Xorg service: should we remove `intel` from default `videoDrivers`
Date: Tue, 12 Feb 2019 07:53:48 +0000
Message-ID: <55520.c462653730@nixpkgs.nixlore.dev>
In-Reply-To: <55520@nixpkgs.nixlore.dev>
References: <55520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55520#issuecomment-462653730
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically, attaching a projector to Thinkpad doesn't _crash_ with the new X.org and old `intel` driver, it just doesn't produce any readable text on the projector.

Re: documentation — I think the details should be discussed in the PR as change requests. My values are «Firefox and terminal and PDF viewers work on all screens > XScreenSaver hacks LavaLite & Menger work acceptable > what else is there to wish?», so I am not sure what are the main tradeoffs to document (and advice on placement is welcome, right now I only put a release note about the change)
