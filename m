From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beets: Include patch or change replaygain backend
Date: Sun, 25 Oct 2015 18:12:34 +0000
Message-ID: <10376.c150949601@nixpkgs.nixlore.dev>
In-Reply-To: <10376@nixpkgs.nixlore.dev>
References: <10376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10376#issuecomment-150949601
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig friendly reminder that https://github.com/sampsyo/beets/commit/225ba282cdcf57b62a4659857f16e319118c961d is not yet fixed, the error is only caught and logged.
We should either fix the error upstream or switch to a different backend.
