From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel: add fixed output test case
Date: Tue, 23 Jul 2019 10:23:42 +0000
Message-ID: <63645.c514150871@nixpkgs.nixlore.dev>
In-Reply-To: <63645@nixpkgs.nixlore.dev>
References: <63645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63645#issuecomment-514150871
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dm-sonnet` is failing on linux.
`bazel-watcher` is failing on darwin (as noted in https://github.com/NixOS/nixpkgs/issues/65268).

@kalbasit can you take a look at `bazel-watcher`? @timokau you are maintaining `dm-sonnet`, can you look into it?
