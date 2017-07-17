From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-bad: build gtksink plugin
Date: Mon, 17 Jul 2017 13:36:22 +0000
Message-ID: <27005.c315757474@nixpkgs.nixlore.dev>
In-Reply-To: <27005@nixpkgs.nixlore.dev>
References: <27005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27005#issuecomment-315757474
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should it be made optional like FAAC support?

I think that would be better, yes. Say we have `corebird`, then it could override the expression using a version that has this plugin.
