From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homebox: enable structuredAttrs
Date: Tue, 22 Dec 2026 19:27:16 +0000
Message-ID: <605821.c7964625622@nixpkgs.nixlore.dev>
In-Reply-To: <605821@nixpkgs.nixlore.dev>
References: <605821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605821#issuecomment-7964625622
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222192716.gZUUxegZXrPbTblc8m1_PA6LjFcavAuLWUL8-iwT92A@z>

Yes, this is expected. The issue is just linked to explain the big diff, this PR is strictly about structuredAttrs. I would have explained how/why this fixes it and added a "Fixes: https://github.com/NixOS/nixpkgs/issues/605793" otherwise.
Sorry if that wasn't clear.
