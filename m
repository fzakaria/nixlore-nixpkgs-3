From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfido2: make builds reproducible
Date: Tue, 21 Apr 2020 19:26:03 +0000
Message-ID: <85659.c617365585@nixpkgs.nixlore.dev>
In-Reply-To: <85659@nixpkgs.nixlore.dev>
References: <85659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85659#issuecomment-617365585
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe gzip should have a setup hook that exports GZIP="-n"?

Or maybe the whole build system should do this by default? Are there good reasons why NOT to do it?
