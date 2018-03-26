From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: WIP make "unsafe" GStreamer plugins non-default
Date: Mon, 26 Mar 2018 19:43:58 +0000
Message-ID: <37292.c376287897@nixpkgs.nixlore.dev>
In-Reply-To: <37292@nixpkgs.nixlore.dev>
References: <37292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37292#issuecomment-376287897
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* One of those depended on a third party SDK. Which had to be prefetched. Fairly sure that was `gst-plugins-ugly` but I don't have that written down.
* I only know some media layer depends on the gstreamer components. However, for my usage it only ever uses the basic HW input/output components. None of the transcoding or input/output format support that is in `gst-plugins-ugly` or `bad` for that matter.

I'll test including `bad` and disabling `ugly` by default
