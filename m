From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Added package libvmaf.
Date: Tue, 08 Oct 2019 04:40:12 +0000
Message-ID: <70692.c539319115@nixpkgs.nixlore.dev>
In-Reply-To: <70692@nixpkgs.nixlore.dev>
References: <70692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70692#issuecomment-539319115
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please refactor the addition of you as a maintainer into a separate commit :)
should be:
```
maintainers: add cfsmp3
libvmaf: init at <version>
ffmpeg-full: Add lbvmaf support
```
