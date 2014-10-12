From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] change md5sum to sha256sum for a few packages
Date: Sun, 12 Oct 2014 17:03:40 +0000
Message-ID: <4498.c58809953@nixpkgs.nixlore.dev>
In-Reply-To: <4498@nixpkgs.nixlore.dev>
References: <4498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4498#issuecomment-58809953
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti thanks for merging and sorry for any inconvenience regarding this patch and the lack of testing. I checked this PR now with `file` and `md5sum` . It seems that cups was the only broken package i introduced with this PR.
