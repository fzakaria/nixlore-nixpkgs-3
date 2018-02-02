From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add setFunctionArgs lib function.
Date: Fri, 02 Feb 2018 10:46:06 +0000
Message-ID: <34466.r93582576@nixpkgs.nixlore.dev>
In-Reply-To: <34466@nixpkgs.nixlore.dev>
References: <34466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34466#pullrequestreview-93582576
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`setFunctionArgs` looks nice. I don't think that I'd use it in the Haskell infrastructure, though. Having access to plain data for those packages can be useful, but you can do that today already AFAIK.

I like the notion of simplifying access to plain data of those builds, but then I'd rather continue to explore https://github.com/NixOS/rfcs/pull/3, which goes much farther than this approach.
