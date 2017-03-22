From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] munin: 2.0.30 -> 2.0.33; for CVE-2017-6188
Date: Wed, 22 Mar 2017 07:01:17 +0000
Message-ID: <24182.c288315029@nixpkgs.nixlore.dev>
In-Reply-To: <24182@nixpkgs.nixlore.dev>
References: <24182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24182#issuecomment-288315029
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92: This doesn't apply cleanly on release-16.09: we need to cherry-pick a couple of other munin commits before this one. I can test / backport to release-16.09 after this gets merged to master.
