From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Do not verify SSL peer when fetching sources
Date: Wed, 31 May 2017 14:34:37 +0000
Message-ID: <26273.r41246460@nixpkgs.nixlore.dev>
In-Reply-To: <26273@nixpkgs.nixlore.dev>
References: <26273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26273#pullrequestreview-41246460
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result integrity is not the only reason to use SSL. We shouldn't expose the specific packages our users download to a clever enough MITM
