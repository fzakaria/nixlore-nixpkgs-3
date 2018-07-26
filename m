From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: do jumbo builds
Date: Thu, 26 Jul 2018 18:01:54 +0000
Message-ID: <43658.c408183485@nixpkgs.nixlore.dev>
In-Reply-To: <43658@nixpkgs.nixlore.dev>
References: <43658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43658#issuecomment-408183485
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ekleog awesome find! I wonder why didn't we use it earlier, I remember looking at unity (they used to be called that) builds when I just started looking into Chromium in NixOS, but I thought it wasn't used for some reason not known to me.

I've started build with new Chromium version on my build VM, will report results back tomorrow (unless it finishes too fast).

Btw, upstream recently (couple of weeks ago) extracted gn from Chromium repo, so we will be able to build it separately and shave a bit more time off Chromium builds.
