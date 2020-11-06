From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 75: opencv-3.4.7: 1 advisory
Date: Fri, 06 Nov 2020 00:46:19 +0000
Message-ID: <68573.c722732023@nixpkgs.nixlore.dev>
In-Reply-To: <68573@nixpkgs.nixlore.dev>
References: <68573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68573#issuecomment-722732023
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- CVE-2019-14493: Still affected with `opencv3` (and `opencv2`? maybe but we should consider to migrate to newer version).
  DoS by null pointer dereferencing with crafted input.
  Upstream bug: https://github.com/opencv/opencv/issues/16951 <q>Regular C++ exceptions are raised on passed reproducer data. (...) So there is no real problem yet. Fixes may be partially applicable onto 3.4 branch.</q>
