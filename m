From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] connman: 1.37 -> 1.38
Date: Sat, 28 Mar 2020 01:12:46 +0000
Message-ID: <83473.r383268673@nixpkgs.nixlore.dev>
In-Reply-To: <83473@nixpkgs.nixlore.dev>
References: <83473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83473#pullrequestreview-383268673
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This PR looks good to me. The many options are well organized.

I have tested on my notebook with wifi and ethernet connections.

Maybe an option could be added to the `connman` service to select the `connman` package, as there will be three to choose from: `connman`, `connmanMinimal` and `connmanFull`.

Reviewed-by: romildo <romildo@users.noreply.github.com>
