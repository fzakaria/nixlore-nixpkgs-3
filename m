From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document why versionedDerivation should not be used
Date: Sat, 15 Mar 2014 09:58:13 +0000
Message-ID: <1957.c37721965@nixpkgs.nixlore.dev>
In-Reply-To: <1957@nixpkgs.nixlore.dev>
References: <1957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1957#issuecomment-37721965
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Docs: similar view from me. I think the transition should be discussed, at the very least (in a separate issue). Docbook has many advantages, but it does seem difficult to edit, which makes the docs rot.
- Duplication: yes, I agree that usually most of effort comes from testing the changes. It probably depends on the particular package, how people agree. I had factored out common stuff in a few packages, and it did get accepted (after a few iterations).
