From: "luke-clifton" <luke-clifton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvtm-unstable: init at 2018-03-31
Date: Mon, 05 Nov 2018 07:43:52 +0000
Message-ID: <49770.c435781214@nixpkgs.nixlore.dev>
In-Reply-To: <49770@nixpkgs.nixlore.dev>
References: <49770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49770#issuecomment-435781214
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. dvtm releases are uncommon because the common use-case is to compile from source and apply patches as configuration. Since the last release, there are a few fixes for Darwin, and the patch added as part of this commit fixes a dirty buffer issue which makes it unusable with certain programs.

2. No. Would you prefer I inlined the patch?

3. The latest release doesn't work with Darwin (except with the patch I provided last time), and has dirty buffer issues in some cases. I could rejig this and submit a larger patch based of the previous release if that would be more palatable? I just thought that this was more honest...
