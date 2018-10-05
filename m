From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: -bin as suffix for packages not build from source
Date: Fri, 05 Oct 2018 17:32:45 +0000
Message-ID: <47916.r162133986@nixpkgs.nixlore.dev>
In-Reply-To: <47916@nixpkgs.nixlore.dev>
References: <47916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47916#pullrequestreview-162133986
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think this should be not part of the name because it makes it harder to get rid of -bin aliases because people will start to use them. In most case once we are able to build from source we can drop the binary version.
