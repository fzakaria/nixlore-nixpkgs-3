From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: add setup-hook to stop gzip from adding timestamps to headers
Date: Fri, 01 May 2020 19:54:30 +0000
Message-ID: <86493.c622539095@nixpkgs.nixlore.dev>
In-Reply-To: <86493@nixpkgs.nixlore.dev>
References: <86493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86493#issuecomment-622539095
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct, although the idiomatic way would be to use the `setupHook` attribute.
