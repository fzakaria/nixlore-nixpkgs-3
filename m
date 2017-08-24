From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: include test.support and test.regrtest
Date: Thu, 24 Aug 2017 16:31:25 +0000
Message-ID: <28540.c324687925@nixpkgs.nixlore.dev>
In-Reply-To: <28540@nixpkgs.nixlore.dev>
References: <28540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28540#issuecomment-324687925
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR makes test.support and test.regrtest available across all versions of cpython:

Why make those two available but not the rest of the test suite?

If anything needs to be fixed, sure, we do that. But without any motivation for why it is needed I am inclined to close this PR.
