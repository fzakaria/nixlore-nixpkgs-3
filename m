From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ZNC module
Date: Wed, 14 May 2014 21:01:06 +0000
Message-ID: <2582.c43137056@nixpkgs.nixlore.dev>
In-Reply-To: <2582@nixpkgs.nixlore.dev>
References: <2582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2582#issuecomment-43137056
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These commits can/should be squashed. At least, the order of the commits should be so that every version of nixpkgs builds. I.e. the module file must exist before it is added to the module list.
