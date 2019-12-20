From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 79: mupdf-1.14.0: 1 advisory
Date: Fri, 20 Dec 2019 10:32:07 +0000
Message-ID: <76007.c567877354@nixpkgs.nixlore.dev>
In-Reply-To: <76007@nixpkgs.nixlore.dev>
References: <76007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76007#issuecomment-567877354
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So we should pick at least the low hanging fruit and fix those packages for which an easy fix is available. But feel free to dismiss 19.03 tickets which are too time-consuming to fix.

@ckauhaus I'm strictly opposing this approach, as this will give a false sense of security to these users. They need to be aware of what they are into. What can be done is revising the support policy for future releases: General support ends once a new release is available (with a grace period of a few weeks) and support for a selected subset of packages is guaranteed until one further release.
This allows to focus the limited resources available for security maintenance and end-users are always aware of what they can expect.
