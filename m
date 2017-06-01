From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New coq head
Date: Thu, 01 Jun 2017 21:00:41 +0000
Message-ID: <26180.c305619040@nixpkgs.nixlore.dev>
In-Reply-To: <26180@nixpkgs.nixlore.dev>
References: <26180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26180#issuecomment-305619040
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were some objections being raised on using a version starting with `8.7pre` as no 8.7 version of Coq has been released yet. So I've followed @bjornfor's suggestion in #26173 to use a version number based on `git describe`. For the `coq-version` attribute, since I think it would be wrong to use `8.6`, I put `trunk` which is in fact the version info that Coq provides for this version (because it is the development branch).

Now I'd like a proper review on the factoring aspect. Maybe from @jwiegley?
