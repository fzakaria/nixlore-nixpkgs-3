From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gstreamer 1.16.1
Date: Tue, 15 Oct 2019 00:16:49 +0000
Message-ID: <70690.r301598629@nixpkgs.nixlore.dev>
In-Reply-To: <70690@nixpkgs.nixlore.dev>
References: <70690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70690#pullrequestreview-301598629
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

According to [release notes](https://gstreamer.freedesktop.org/releases/1.16/#1.16.1):

* bad: should build with opencv4
* bad: Does not newly added `colormanagement` meson option break stuff?
* vaapi: the patch seems to have been backported to 1.16.1: https://gitlab.freedesktop.org/gstreamer/gstreamer-vaapi/commit/8c11de79260105c5ad38454c7766290e6994fa11
