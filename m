From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sssd`-based auth not working in Ubuntu 17.10
Date: Mon, 05 Feb 2018 13:32:29 +0000
Message-ID: <34624.c363085375@nixpkgs.nixlore.dev>
In-Reply-To: <34624@nixpkgs.nixlore.dev>
References: <34624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34624#issuecomment-363085375
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might work if you enabled nscd on the Ubuntu. Though I'm not sure how well two different glibc versions manage to talk to each other with the nscd protocol.
