From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-watcher: 0.13.0 -> 0.13.1
Date: Fri, 29 May 2020 07:44:04 +0000
Message-ID: <88244.c635817170@nixpkgs.nixlore.dev>
In-Reply-To: <88244@nixpkgs.nixlore.dev>
References: <88244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88244#issuecomment-635817170
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @marsam, 

since bazel is bazel_3 now (#87726), you need to replace the sha256 for fetchAttrs with `1wivfpqa60bxsxqaw6yd5rprf3r820r94rk1wz7jrz1y593zia9s` now.
