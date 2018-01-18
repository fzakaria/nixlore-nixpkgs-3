From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: hydra: enable darwin build on 2017-11-21
Date: Thu, 18 Jan 2018 07:28:42 +0000
Message-ID: <33985.c358561164@nixpkgs.nixlore.dev>
In-Reply-To: <33985@nixpkgs.nixlore.dev>
References: <33985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33985#issuecomment-358561164
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh man, i should be damned to have overlooked them missing atomic template instantiations for `unsigned long long` instead of the provided `unsigned long`. However, i am really curious why gcc is more forgiveful.
